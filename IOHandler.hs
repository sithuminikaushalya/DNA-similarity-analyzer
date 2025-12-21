-- IOHandler.hs
module IOHandler
  ( runInteractive
  , runBatchFromFile
  ) where

import DataTypes (DNASequence(..), BatchInput(..))
import Utils (prepareSequence, readPairsFromCSV)
import Processing (analyzePair)
import Report (prettyPrintResult, headerCSV, csvLineFromResult)
import System.IO (writeFile)
import Control.Monad (unless)

-- Interactive mode: prompt user for two sequences and print result
runInteractive :: IO ()
runInteractive = do
  putStrLn "=== DNA Sequence Similarity Analyzer (Interactive Mode) ==="
  putStrLn "Enter first DNA sequence (letters A,T,G,C allowed):"
  s1 <- getLine
  putStrLn "Enter second DNA sequence:"
  s2 <- getLine
  let seq1 = prepareSequence s1
      seq2 = prepareSequence s2
      result = analyzePair seq1 seq2
  putStrLn "\n-- Result --"
  putStrLn $ prettyPrintResult result

-- Batch mode: read input file content, parse lines, analyze each pair
-- Each input line must be: label,seq1,seq2
-- Outputs results to console and writes CSV file with results
runBatchFromFile :: FilePath -> FilePath -> IO ()
runBatchFromFile inputPath outputCSV = do
  content <- readFile inputPath
  let (errors, inputs) = readPairsFromCSV content
  -- report parsing warnings if any
  unless (null errors) $ do
    putStrLn "Warnings while parsing input file:"
    mapM_ (putStrLn . ("  " ++)) errors

  if null inputs
    then putStrLn "No valid input pairs found. Aborting batch run."
    else do
      let results = map (\(BatchInput _ s1 s2) -> analyzePair s1 s2) inputs
          csvLines = headerCSV : map csvLineFromResult results
      -- write CSV to output file
      writeFile outputCSV (unlines csvLines)
      putStrLn $ "Batch analysis complete. Results written to: " ++ outputCSV
      putStrLn "Detailed results:"
      mapM_ (putStrLn . prettyPrintResult) results

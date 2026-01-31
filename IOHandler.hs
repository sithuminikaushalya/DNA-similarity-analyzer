{-# LANGUAGE ScopedTypeVariables #-}

module IOHandler
  ( runInteractive
  , runBatchFromFile
  , runRealtime
  ) where

import DataTypes (DNASequence(..), BatchInput(..))
import Utils (prepareSequence, readPairsFromCSV)
import Processing (analyzePair)
import Report (prettyPrintResult, headerCSV, csvLineFromResult)
import System.IO (writeFile, hPutStrLn, stderr)
import Control.Monad (unless)
import Data.Time (getCurrentTime)
import System.Exit (exitWith, ExitCode(..))
import Control.Exception (catch, SomeException)

----------------------------------------
-- Interactive Mode (with validation)
----------------------------------------
runInteractive :: IO ()
runInteractive = do
  putStrLn "=== DNA Sequence Similarity Analyzer (Interactive Mode) ==="
  putStrLn "Enter first DNA sequence:"
  s1 <- getLine
  putStrLn "Enter second DNA sequence:"
  s2 <- getLine
  
  let seq1 = prepareSequence s1
      seq2 = prepareSequence s2
  
  -- Report if sequences were modified during cleaning
  unless (cleanedLength s1 == length (unDNA seq1)) $
    putStrLn $ "Warning: Removed " ++ show (cleanedLength s1 - length (unDNA seq1)) ++ " invalid characters from sequence 1"
  unless (cleanedLength s2 == length (unDNA seq2)) $
    putStrLn $ "Warning: Removed " ++ show (cleanedLength s2 - length (unDNA seq2)) ++ " invalid characters from sequence 2"
  
  let result = analyzePair seq1 seq2
  putStrLn "\n-- Result --"
  putStrLn $ prettyPrintResult result
  where
    cleanedLength s = length (filter (`elem` "ATGCatgc") s)

----------------------------------------
-- Batch Mode (with error handling)
----------------------------------------
runBatchFromFile :: FilePath -> FilePath -> IO ()
runBatchFromFile inputPath outputCSV = do
  contentResult <- readFileMayBe inputPath
  
  case contentResult of
    Left errMsg -> do
      hPutStrLn stderr $ "Error reading file: " ++ errMsg
      exitWith (ExitFailure 1)
      
    Right content -> do
      let (errors, inputs) = readPairsFromCSV content
  
      unless (null errors) $ do
        putStrLn "Warnings:"
        mapM_ putStrLn errors
  
      if null inputs
        then putStrLn "No valid input pairs found."
        else do
          let results = map (\(BatchInput _ s1 s2) -> analyzePair s1 s2) inputs
              csvLines = headerCSV : map csvLineFromResult results
          
          writeResult <- writeFileMayBe outputCSV (unlines csvLines)
          case writeResult of
            Left errMsg -> do
              hPutStrLn stderr $ "Error writing output: " ++ errMsg
              exitWith (ExitFailure 1)
            Right _ -> do
              putStrLn $ "Batch analysis completed. Results written to: " ++ outputCSV
              mapM_ (putStrLn . prettyPrintResult) results

----------------------------------------
-- REAL-TIME MODE (with validation)
----------------------------------------
runRealtime :: IO ()
runRealtime = do
  putStrLn "=== Real-Time DNA Sequence Analyzer ==="
  putStrLn "Type 'exit' at any time to stop."
  realtimeLoop

realtimeLoop :: IO ()
realtimeLoop = do
  putStrLn "\nEnter DNA sequence 1:"
  s1 <- getLine
  if s1 == "exit"
    then putStrLn "Real-time analysis stopped."
    else do
      putStrLn "Enter DNA sequence 2:"
      s2 <- getLine
      if s2 == "exit"
        then putStrLn "Real-time analysis stopped."
        else do
          time <- getCurrentTime
          let seq1 = prepareSequence s1
              seq2 = prepareSequence s2
          
          -- Report if sequences were modified
          unless (cleanedLength s1 == length (unDNA seq1)) $
            putStrLn $ "Warning: Removed " ++ show (cleanedLength s1 - length (unDNA seq1)) ++ " invalid characters from sequence 1"
          unless (cleanedLength s2 == length (unDNA seq2)) $
            putStrLn $ "Warning: Removed " ++ show (cleanedLength s2 - length (unDNA seq2)) ++ " invalid characters from sequence 2"
          
          let result = analyzePair seq1 seq2
          putStrLn $ "\n[Time: " ++ show time ++ "]"
          putStrLn $ prettyPrintResult result
          realtimeLoop
  where
    cleanedLength s = length (filter (`elem` "ATGCatgc") s)

----------------------------------------
-- Helper functions for safe file operations
----------------------------------------
readFileMayBe :: FilePath -> IO (Either String String)
readFileMayBe path = do
  result <- (Right <$> readFile path) `catch` (\(e :: SomeException) -> return (Left (show e)))
  return result

writeFileMayBe :: FilePath -> String -> IO (Either String ())
writeFileMayBe path content = do
  result <- (writeFile path content >> return (Right ())) `catch` (\(e :: SomeException) -> return (Left (show e)))
  return result


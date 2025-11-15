-- Main.hs
module Main where

import System.Environment (getArgs)
import IOHandler (runInteractive, runBatchFromFile)

usage :: String
usage = unlines
  [ "DNA Sequence Similarity Analyzer"
  , "Usage:"
  , "  interactive mode:    ./dna-analyzer"
  , "  batch mode:          ./dna-analyzer batch input.txt output.csv"
  , ""
  , "Input file format (per line): label,sequence1,sequence2"
  ]

main :: IO ()
main = do
  args <- getArgs
  case args of
    [] -> runInteractive
    ["help"] -> putStrLn usage
    ("batch":inPath:outPath:_) -> runBatchFromFile inPath outPath
    _  -> putStrLn usage

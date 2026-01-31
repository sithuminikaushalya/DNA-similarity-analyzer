module Main where

import WebUI (runWebUI)
import System.Environment (getArgs)
import IOHandler
  ( runInteractive
  , runBatchFromFile
  , runRealtime
  )

usage :: String
usage = unlines
  [ "DNA Sequence Similarity Analyzer"
  , ""
  , "Usage:"
  , "  dna-similarity-analyzer"
  , "      Run interactive mode"
  , ""
  , "  dna-similarity-analyzer batch input.txt output.csv"
  , "      Run batch analysis from file"
  , ""
  , "  dna-similarity-analyzer realtime"
  , "      Run real-time streaming DNA analysis"
  , ""
  , "  dna-similarity-analyzer web"
  , "      Start web-based real-time DNA analyzer"
  ]


main :: IO ()
main = do
  args <- getArgs
  case args of
    [] -> runInteractive
    ["help"] -> putStrLn usage
    ["realtime"] -> runRealtime
    ["web"] -> runWebUI
    ("batch":inPath:outPath:_) -> runBatchFromFile inPath outPath
    _ -> putStrLn usage

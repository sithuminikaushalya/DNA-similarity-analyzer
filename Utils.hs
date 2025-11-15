-- Utils.hs
module Utils
  ( cleanSequence
  , prepareSequence
  , splitOn
  , readPairsFromCSV
  ) where

import Data.Char (toUpper)
import DataTypes (DNASequence(..), BatchInput(..))

-- Keep only valid DNA letters (A,T,G,C) and uppercase them
cleanSequence :: String -> String
cleanSequence s = filter (`elem` "ATGC") $ map toUpper s

-- Wrap cleaned string into DNASequence
prepareSequence :: String -> DNASequence
prepareSequence = DNASequence . cleanSequence

-- Simple split on a character (no external libraries). Used to parse CSV lines.
splitOn :: Char -> String -> [String]
splitOn _ "" = []
splitOn delim str =
  let (token, rest) = span (/= delim) str
  in token : case rest of
       [] -> []
       (_:xs) -> splitOn delim xs

-- Very small CSV reader: expects lines like label,seq1,seq2
-- Ignores blank lines and trims no further — input must be reasonably clean.
readPairsFromCSV :: String -> [BatchInput]
readPairsFromCSV content =
  let ls = filter (not . null) (lines content)
      parseLine l =
        case splitOn ',' l of
          (lab:s1:s2:_) -> BatchInput lab (prepareSequence s1) (prepareSequence s2)
          _             -> error $ "Invalid CSV line (expect label,seq1,seq2): " ++ l
  in map parseLine ls

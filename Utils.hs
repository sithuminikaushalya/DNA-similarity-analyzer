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

-- CSV reader: returns (errors, successful parses)
-- Each error is a readable message describing the malformed line.
-- This keeps the function pure while allowing the caller to decide how to report errors.
readPairsFromCSV :: String -> ([String], [BatchInput])
readPairsFromCSV content =
  let ls = filter (not . null) (lines content)
      parseLine l =
        case splitOn ',' l of
          (lab:s1:s2:_) -> Right $ BatchInput lab (prepareSequence s1) (prepareSequence s2)
          _             -> Left $ "Invalid CSV line (expect label,seq1,seq2): " ++ l
      parsed = map parseLine ls
      errors = [e | Left e <- parsed]
      successes = [v | Right v <- parsed]
  in (errors, successes)

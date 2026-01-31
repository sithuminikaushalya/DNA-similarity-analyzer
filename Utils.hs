module Utils
  ( cleanSequence
  , prepareSequence
  , splitOn
  , readPairsFromCSV
  ) where

import Data.Char (toUpper)
import DataTypes (DNASequence(..), BatchInput(..))

--------------------------------------------------
-- REAL DNA CLEANING (FASTA + RAW INPUT SUPPORT)
--------------------------------------------------
-- This function:
--  • Removes FASTA headers (lines starting with '>')
--  • Joins multi-line DNA
--  • Uppercases characters
--  • Keeps only valid DNA bases: A, T, G, C
--------------------------------------------------
cleanSequence :: String -> String
cleanSequence =
  filter (`elem` "ATGC")
  . map toUpper
  . concat
  . filter (not . isHeader)
  . lines
  where
    isHeader line = not (null line) && head line == '>'

--------------------------------------------------
-- Wrap cleaned DNA into a type-safe structure
--------------------------------------------------
prepareSequence :: String -> DNASequence
prepareSequence = DNASequence . cleanSequence

--------------------------------------------------
-- Simple split function (used for CSV parsing)
--------------------------------------------------
splitOn :: Char -> String -> [String]
splitOn _ "" = []
splitOn delim str =
  let (token, rest) = span (/= delim) str
  in token : case rest of
      []      -> []
      (_:xs)  -> splitOn delim xs

--------------------------------------------------
-- CSV Reader for Batch Mode
-- Expected format per line:
-- label,sequence1,sequence2
--------------------------------------------------
readPairsFromCSV :: String -> ([String], [BatchInput])
readPairsFromCSV content =
  let ls = filter (not . null) (lines content)

      parseLine l =
        case splitOn ',' l of
          (lab:s1:s2:_) ->
            Right $ BatchInput lab
                    (prepareSequence s1)
                    (prepareSequence s2)
          _ ->
            Left $ "Invalid CSV line (expected label,seq1,seq2): " ++ l

      parsed     = map parseLine ls
      errors     = [e | Left e  <- parsed]
      successes  = [v | Right v <- parsed]

  in (errors, successes)

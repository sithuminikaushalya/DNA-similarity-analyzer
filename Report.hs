module Report
  ( prettyPrintResult
  , csvLineFromResult
  , headerCSV
  ) where

import DataTypes (SimilarityResult(..), DNASequence(..))
import Text.Printf (printf)

-- pretty print one result to console (multi-line structured)
prettyPrintResult :: SimilarityResult -> String
prettyPrintResult r =
  let s1 = unDNA (sSeq1 r)
      s2 = unDNA (sSeq2 r)
      exact = sExactMatches r
      aline = sAlignedLength r
      exactP = sExactPercent r
      ld = sLevenshtein r
      levS = sLevenshteinSim r
  in unlines
     [ "----------------------------------------"
     , "Sequence 1: " ++ s1
     , "Sequence 2: " ++ s2
     , "Aligned length: " ++ show aline
     , "Exact matches: " ++ show exact ++ " / " ++ show aline
     , "Exact match percentage: " ++ showFF exactP ++ " %"
     , "Levenshtein distance: " ++ show ld
     , "Levenshtein normalized similarity: " ++ showFF levS ++ " %"
     , "----------------------------------------"
     ]

-- CSV helpers
headerCSV :: String
headerCSV = "seq1,seq2,alignedLen,exactMatches,exactPercent,levenshtein,levenshteinPercent"

-- Quote and escape a field for CSV output (RFC4180 style for quotes)
-- FIXED: Original code had malformed closing quote - was "\""
-- Now correctly produces: "value" with proper closing quote
quoteCSV :: String -> String
quoteCSV s = '"' : escaped ++ ['"']
  where
    escaped = concatMap escapeChar s
    escapeChar '"' = "\"\""
    escapeChar c    = [c]

csvLineFromResult :: SimilarityResult -> String
csvLineFromResult r =
  let s1 = quoteCSV (unDNA (sSeq1 r))
      s2 = quoteCSV (unDNA (sSeq2 r))
  in concat [ s1, ",", s2, ","
            , show (sAlignedLength r), ","
            , show (sExactMatches r), ","
            , showFF (sExactPercent r), ","
            , show (sLevenshtein r), ","
            , showFF (sLevenshteinSim r) ]

-- format double to 2 decimal places using printf
showFF :: Double -> String
showFF x = printf "%.2f" x

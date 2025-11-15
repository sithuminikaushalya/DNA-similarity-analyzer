-- Processing.hs
module Processing
  ( exactMatchCount
  , levenshtein
  , normalizedLevenshteinSimilarity
  , analyzePair
  ) where

import DataTypes (DNASequence(..), SimilarityResult(..))

-----------------------------------------
-- 1) Exact Match (Aligned Comparison)
-----------------------------------------
-- Pure recursive function: compares base-by-base
exactMatchCount :: String -> String -> Int
exactMatchCount [] _ = 0
exactMatchCount _ [] = 0
exactMatchCount (x:xs) (y:ys)
  | x == y    = 1 + exactMatchCount xs ys
  | otherwise = exactMatchCount xs ys

-----------------------------------------
-- 2) Levenshtein Distance (Clean DP Version)
-----------------------------------------
-- Clear, pure dynamic programming implementation.
levenshtein :: String -> String -> Int
levenshtein a b = table !! la !! lb
  where
    la = length a
    lb = length b

    table :: [[Int]]
    table =
      [[ cell i j | j <- [0..lb] ] | i <- [0..la] ]

    cell :: Int -> Int -> Int
    cell 0 j = j
    cell i 0 = i
    cell i j =
      let cost = if a !! (i - 1) == b !! (j - 1) then 0 else 1
      in minimum
         [ table !! (i - 1) !! j     + 1  -- deletion
         , table !! i     !! (j - 1) + 1  -- insertion
         , table !! (i - 1) !! (j - 1) + cost -- substitution
         ]

-----------------------------------------
-- 3) Normalized Similarity (0–100%)
-----------------------------------------
normalizedLevenshteinSimilarity :: String -> String -> Double
normalizedLevenshteinSimilarity s1 s2 =
  let d = levenshtein s1 s2
      m = max (length s1) (length s2)
  in if m == 0
       then 100.0
       else (1.0 - fromIntegral d / fromIntegral m) * 100.0

-----------------------------------------
-- 4) Combine all into a SimilarityResult
-----------------------------------------
analyzePair :: DNASequence -> DNASequence -> SimilarityResult
analyzePair (DNASequence s1) (DNASequence s2) =
  let alignedLen = min (length s1) (length s2)
      exact      = exactMatchCount s1 s2
      exactPct   = if alignedLen == 0
                    then 0
                    else (fromIntegral exact / fromIntegral alignedLen) * 100.0
      dist       = levenshtein s1 s2
      levSim     = normalizedLevenshteinSimilarity s1 s2
  in SimilarityResult
      (DNASequence s1)
      (DNASequence s2)
      exact
      alignedLen
      exactPct
      dist
      levSim

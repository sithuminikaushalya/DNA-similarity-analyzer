-- DataTypes.hs
module DataTypes
  ( DNASequence(..)
  , SimilarityResult(..)
  , BatchInput(..)
  ) where

-- Wrapper for a DNA sequence string to improve type-safety
newtype DNASequence = DNASequence { unDNA :: String } deriving (Eq, Show)

-- A structured result for a single comparison
data SimilarityResult = SimilarityResult
  { sSeq1            :: DNASequence    -- first sequence (cleaned)
  , sSeq2            :: DNASequence    -- second sequence (cleaned)
  , sExactMatches    :: Int            -- number of exact base matches (aligned)
  , sAlignedLength   :: Int            -- length used for exact match (min len)
  , sExactPercent    :: Double         -- percentage exact match (0..100)
  , sLevenshtein     :: Int            -- Levenshtein distance
  , sLevenshteinSim  :: Double         -- normalized similarity (0..100)
  } deriving (Eq, Show)

-- For batch input: pair label, seq1, seq2
data BatchInput = BatchInput
  { bLabel :: String
  , bSeq1  :: DNASequence
  , bSeq2  :: DNASequence
  } deriving (Eq, Show)

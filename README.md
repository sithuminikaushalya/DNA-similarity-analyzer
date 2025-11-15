# DNA Sequence Similarity Analyzer

## Group members
- Member A
- Member B
- Member C
- Member D

## Project overview
This Haskell application compares DNA sequences and reports:
- Exact match count & percentage (aligned region)
- Levenshtein distance and normalized similarity

It demonstrates functional programming concepts: pure functions, recursion, ADTs, and modular design.

## Files
- `Main.hs` — program entry point (CLI)
- `DataTypes.hs` — ADTs and result types
- `Utils.hs` — preparing/cleaning & CSV parsing
- `Processing.hs` — exact match & Levenshtein algorithms (pure)
- `IOHandler.hs` — interactive & batch I/O
- `Report.hs` — pretty printing & CSV export
- `TestSamples.txt` — sample batch input

## How to build & run
1. Build:
   ```bash
   ghc Main.hs -o dna-analyzer

# DNA Sequence Similarity Analyzer

## Group members
- EG/2020/3818 - Amarasinghe WLSK
- EG/2020/3964 - Hettiarachchi UADD
- EG/2020/4061 - Maduwantha BKTR
- EG/2020/4146 - Ranaweera RAPI

## Project overview
This Haskell application compares DNA sequences and reports:
- Exact match count & percentage (aligned region)
- Levenshtein distance and normalized similarity

It demonstrates functional programming concepts: pure functions, recursion, ADTs, and modular design.

## Objectives

- Apply functional programming principles using Haskell
- Demonstrate pure functions and recursion
- Use algebraic data types (ADTs) for safe data modeling
- Separate computation logic from input/output
- Solve a real-world bioinformatics-inspired problem

## Problem Description

DNA sequences consist of four nucleotide bases: **A, T, G, and C**.  
Comparing DNA sequences is a common task in bioinformatics, medical research, and genetics.

This system:
- Accepts DNA sequences as input
- Cleans invalid characters
- Calculates similarity metrics
- Produces structured console and CSV outputs
- Supports both interactive and batch modes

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


---

## Functional Programming Concepts Used

### Pure Functions
All core logic functions are pure and side-effect free.
Examples:
- `exactMatchCount`
- `levenshtein`
- `analyzePair`

### Recursion
DNA sequences are compared using recursive function calls instead of loops.

### Immutability
Once created, values are never modified. All computations return new values.

### Algebraic Data Types (ADTs)
Custom data types improve clarity and type safety:
- `DNASequence`
- `SimilarityResult`

### Separation of Concerns
- Pure logic: `Processing.hs`
- Input/Output: `IOHandler.hs`

---

## Similarity Metrics Implemented

1. **Exact Match Count**
   - Counts matching bases at aligned positions
   - Computes exact match percentage

2. **Levenshtein Distance**
   - Measures the minimum number of edits required to convert one sequence into another

3. **Normalized Similarity**
   - Converts Levenshtein distance into a percentage (0–100%)

---




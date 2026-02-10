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
- Web interface for real-time analysis

It demonstrates functional programming concepts: pure functions, recursion, ADTs, and modular design.

## Objectives

- Apply functional programming principles using Haskell
- Demonstrate pure functions and recursion
- Use algebraic data types (ADTs) for safe data modeling
- Separate computation logic from input/output
- Solve a real-world bioinformatics-inspired problem
- Build a web interface using Scotty framework

## Problem Description

DNA sequences consist of four nucleotide bases: **A, T, G, and C**.  
Comparing DNA sequences is a common task in bioinformatics, medical research, and genetics.

This system:
- Accepts DNA sequences as input
- Cleans invalid characters
- Calculates similarity metrics
- Produces structured console, CSV, and web outputs
- Supports interactive, batch, real-time, and web modes

## Features

### 1. Web UI Mode
A modern web interface for real-time DNA sequence analysis.
- Clean HTML form for entering sequences
- Instant analysis results display
- Accessible at http://localhost:3000

### 2. Interactive Mode
Command-line mode with real-time input validation:
- Enter sequences directly via keyboard
- Automatic character cleaning and validation
- Immediate results display

### 3. Batch Mode
Process multiple sequence pairs from CSV files:
- Read input from CSV files
- Generate CSV output with results
- Includes sample data in TestSamples.txt

### 4. Real-time Mode
Continuous analysis loop:
- Enter sequences until 'exit' is typed
- Timestamped results for each analysis
- Great for testing multiple sequences

## Files
- `Main.hs` — program entry point (CLI and web routing)
- `WebUI.hs` — web interface using Scotty framework
- `DataTypes.hs` — ADTs and result types
- `Utils.hs` — preparing/cleaning & CSV parsing
- `Processing.hs` — exact match & Levenshtein algorithms (pure)
- `IOHandler.hs` — interactive, batch & real-time I/O
- `Report.hs` — pretty printing & CSV export
- `TestSamples.txt` — sample batch input

## How to build & run

### Prerequisites
- GHC (Glasgow Haskell Compiler) 9.6.7 or later
- Cabal build tool

### Building
```bash
cabal build
```

### Running the application

**Web UI Mode:**
```bash
cabal run dna-similarity-analyzer web
```
Then open http://localhost:3000 in your browser.

**Interactive Mode:**
```bash
cabal run dna-similarity-analyzer interactive
```

**Batch Mode:**
```bash
cabal run dna-similarity-analyzer batch input.csv output.csv
```

**Real-time Mode:**
```bash
cabal run dna-similarity-analyzer realtime
```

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
- `BatchInput`

### Separation of Concerns
- Pure logic: `Processing.hs`
- Web interface: `WebUI.hs`
- Input/Output: `IOHandler.hs`

### Type Classes
- `Report` type class for polymorphic output formatting
- `Read` instance for sequence validation

---

## Similarity Metrics Implemented

1. **Exact Match Count**
   - Counts matching bases at aligned positions
   - Computes exact match percentage

2. **Levenshtein Distance**
   - Measures the minimum number of edits required to convert one sequence into another
   - Uses dynamic programming approach

3. **Normalized Similarity**
   - Converts Levenshtein distance into a percentage (0–100%)

---

## Web API

### Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | `/` | Main form page |
| POST | `/analyze` | Analyze two DNA sequences |

### Form Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `seq1` | Textarea | First DNA sequence |
| `seq2` | Textarea | Second DNA sequence |

### Example Usage

1. Navigate to http://localhost:3000
2. Enter DNA sequence in first textarea, e.g., `ATGCGATCGATCG`
3. Enter DNA sequence in second textarea, e.g., `ATGCCGATCGATCG`
4. Click "Analyze" button
5. View results showing:
   - Hamming Distance
   - Similarity Percentage
   - Matching Positions
   - Mismatching Positions

---

## Technologies Used

- **Language:** Haskell (GHC 9.6.7)
- **Web Framework:** Scotty
- **Build Tool:** Cabal
- **Text Processing:** Data.Text.Lazy
- **CSV Handling:** Custom parser in Utils.hs

---

## Validation and Error Handling

The application includes comprehensive validation:
- Automatic removal of invalid characters (keeps only A, T, G, C)
- Warning messages for removed characters
- Error handling for file operations
- Validation for empty inputs in web mode


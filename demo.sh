#!/bin/bash
# DNA Sequence Similarity Analyzer - Demonstration Script
# This script demonstrates the project and explains the file structure

echo "=========================================="
echo "DNA Sequence Similarity Analyzer"
echo "Functional Programming Project Demo"
echo "=========================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== PROJECT STRUCTURE ===${NC}"
echo ""
echo "The project consists of the following Haskell files:"
echo ""
echo -e "${GREEN}1. Main.hs${NC} - Entry point"
echo "   - Routes commands to different modes (web, interactive, batch, realtime)"
echo ""
echo -e "${GREEN}2. WebUI.hs${NC} - Web Interface (NEW)"
echo "   - Uses Scotty web framework"
echo "   - GET /  - Shows the HTML form"
echo "   - POST /analyze - Processes DNA sequence comparison"
echo "   - Uses Wai middleware for request handling"
echo ""
echo -e "${GREEN}3. DataTypes.hs${NC} - Algebraic Data Types"
echo "   - DNASequence - Newtype wrapper for DNA sequences"
echo "   - SimilarityResult - Contains analysis results"
echo "   - BatchInput - For batch processing CSV data"
echo ""
echo -e "${GREEN}4. Processing.hs${NC} - Pure Logic"
echo "   - exactMatchCount - Counts matching positions"
echo "   - levenshtein - Computes edit distance (recursive)"
echo "   - analyzePair - Combines both metrics"
echo ""
echo -e "${GREEN}5. Utils.hs${NC} - Utility Functions"
echo "   - prepareSequence - Cleans and validates DNA input"
echo "   - readPairsFromCSV - Parses batch input files"
echo ""
echo -e "${GREEN}6. IOHandler.hs${NC} - Input/Output"
echo "   - runInteractive - CLI interactive mode"
echo "   - runBatchFromFile - Process CSV files"
echo "   - runRealtime - Continuous real-time analysis"
echo "   - readFileMayBe / writeFileMayBe - Safe file operations"
echo ""
echo -e "${GREEN}7. Report.hs${NC} - Output Formatting"
echo "   - prettyPrintResult - Human-readable results"
echo "   - headerCSV / csvLineFromResult - CSV export"
echo ""
echo "=========================================="
echo -e "${BLUE}=== FILE EXPLANATION ===${NC}"
echo ""

echo -e "${YELLOW}Key Files Created/Modified for Web Functionality:${NC}"
echo ""

echo -e "${GREEN}WebUI.hs${NC}:"
echo "  - Imports Scotty for web routing"
echo "  - body: Reads POST request data"
echo "  - parseFormData: Parses URL-encoded form data"
echo "  - decodePercent: Handles URL encoding (%20 = space)"
echo "  - page: HTML form template"
echo "  - resultPage: Results display with back link"
echo ""

echo -e "${GREEN}dna-similarity-analyzer.cabal:${NC}"
echo "  - Added 'bytestring' dependency for body parsing"
echo "  - Added 'wai' and 'wai-extra' for web middleware"
echo "  - Added 'transformers' for monad transformer support"
echo ""

echo "=========================================="
echo -e "${BLUE}=== RUNNING THE PROJECT ===${NC}"
echo ""

echo "Building the project..."
cabal build

echo ""
echo "Starting Web UI on port 3000..."
cabal run dna-similarity-analyzer web &
WEB_PID=$!

echo ""
echo "Web server started!"
echo "=========================================="
echo -e "${GREEN}The web interface is now running at:${NC}"
echo -e "${YELLOW}   http://localhost:3000${NC}"
echo ""
echo "To use it:"
echo "1. Open a web browser"
echo "2. Go to http://localhost:3000"
echo "3. Enter DNA sequences in both text areas"
echo "4. Click 'Analyze' to see the results"
echo ""
echo "Example DNA sequences to try:"
echo "  Sequence 1: ATGCGATCGATCG"
echo "  Sequence 2: ATGCCGATCGATCG"
echo ""

echo "=========================================="
echo -e "${BLUE}=== FUNCTIONAL PROGRAMMING CONCEPTS DEMONSTRATED ===${NC}"
echo ""

echo "1. PURE FUNCTIONS (Processing.hs):"
echo "   - No side effects"
echo "   - Same input always produces same output"
echo "   - Example: levenshtein algorithm"
echo ""

echo "2. RECURSION (Processing.hs):"
echo "   - levenshtein uses recursive calls"
echo "   - No loops, only recursion"
echo ""

echo "3. IMMUTABILITY (DataTypes.hs):"
echo "   - DNASequence is a newtype (immutable)"
echo "   - All functions return new values"
echo ""

echo "4. ALGEBRAIC DATA TYPES (DataTypes.hs):"
echo "   - DNASequence { unDNA :: String }"
echo "   - SimilarityResult { ... }"
echo "   - BatchInput { ... }"
echo ""

echo "5. SEPARATION OF CONCERNS:"
echo "   - Pure logic: Processing.hs"
echo "   - Web interface: WebUI.hs"
echo "   - CLI I/O: IOHandler.hs"
echo "   - Output formatting: Report.hs"
echo ""

echo "6. TYPE CLASSES (Report.hs):"
echo "   - Report type class for polymorphic output"
echo ""

echo "=========================================="
echo -e "${GREEN}Demo complete!${NC}"
echo "Press Ctrl+C to stop the web server."


# DNA Sequence Similarity Analyzer - Demonstration Script
# This script demonstrates the project and explains the file structure
# Run this in PowerShell

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "DNA Sequence Similarity Analyzer" -ForegroundColor Cyan
Write-Host "Functional Programming Project Demo" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "=== PROJECT STRUCTURE ===" -ForegroundColor Blue
Write-Host ""
Write-Host "The project consists of the following Haskell files:"
Write-Host ""
Write-Host "1. Main.hs - Entry point" -ForegroundColor Green
Write-Host "   - Routes commands to different modes (web, interactive, batch, realtime)"
Write-Host ""
Write-Host "2. WebUI.hs - Web Interface (NEW)" -ForegroundColor Green
Write-Host "   - Uses Scotty web framework"
Write-Host "   - GET /  - Shows the HTML form"
Write-Host "   - POST /analyze - Processes DNA sequence comparison"
Write-Host "   - Uses Wai middleware for request handling"
Write-Host ""
Write-Host "3. DataTypes.hs - Algebraic Data Types" -ForegroundColor Green
Write-Host "   - DNASequence - Newtype wrapper for DNA sequences"
Write-Host "   - SimilarityResult - Contains analysis results"
Write-Host "   - BatchInput - For batch processing CSV data"
Write-Host ""
Write-Host "4. Processing.hs - Pure Logic" -ForegroundColor Green
Write-Host "   - exactMatchCount - Counts matching positions"
Write-Host "   - levenshtein - Computes edit distance (recursive)"
Write-Host "   - analyzePair - Combines both metrics"
Write-Host ""
Write-Host "5. Utils.hs - Utility Functions" -ForegroundColor Green
Write-Host "   - prepareSequence - Cleans and validates DNA input"
Write-Host "   - readPairsFromCSV - Parses batch input files"
Write-Host ""
Write-Host "6. IOHandler.hs - Input/Output" -ForegroundColor Green
Write-Host "   - runInteractive - CLI interactive mode"
Write-Host "   - runBatchFromFile - Process CSV files"
Write-Host "   - runRealtime - Continuous real-time analysis"
Write-Host "   - readFileMayBe / writeFileMayBe - Safe file operations"
Write-Host ""
Write-Host "7. Report.hs - Output Formatting" -ForegroundColor Green
Write-Host "   - prettyPrintResult - Human-readable results"
Write-Host "   - headerCSV / csvLineFromResult - CSV export"
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "=== FILE EXPLANATION ===" -ForegroundColor Blue
Write-Host ""

Write-Host "Key Files Created/Modified for Web Functionality:" -ForegroundColor Yellow
Write-Host ""

Write-Host "WebUI.hs:" -ForegroundColor Green
Write-Host "  - Imports Scotty for web routing"
Write-Host "  - body: Reads POST request data"
Write-Host "  - parseFormData: Parses URL-encoded form data"
Write-Host "  - decodePercent: Handles URL encoding (%20 = space)"
Write-Host "  - page: HTML form template"
Write-Host "  - resultPage: Results display with back link"
Write-Host ""

Write-Host "dna-similarity-analyzer.cabal:" -ForegroundColor Green
Write-Host "  - Added 'bytestring' dependency for body parsing"
Write-Host "  - Added 'wai' and 'wai-extra' for web middleware"
Write-Host "  - Added 'transformers' for monad transformer support"
Write-Host ""

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "=== HOW TO RUN THE PROJECT ===" -ForegroundColor Blue
Write-Host ""

Write-Host "STEP 1: Build the project" -ForegroundColor Yellow
Write-Host "  Run: cabal build"
Write-Host ""
Write-Host "STEP 2: Start Web UI" -ForegroundColor Yellow
Write-Host "  Run: cabal run dna-similarity-analyzer web"
Write-Host ""
Write-Host "STEP 3: Open in browser" -ForegroundColor Yellow
Write-Host "  Go to: http://localhost:3000"
Write-Host ""

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "=== EXAMPLE USAGE ===" -ForegroundColor Blue
Write-Host ""
Write-Host "1. Open a web browser"
Write-Host "2. Go to http://localhost:3000"
Write-Host "3. Enter DNA sequences:"
Write-Host "   Sequence 1: ATGCGATCGATCG"
Write-Host "   Sequence 2: ATGCCGATCGATCG"
Write-Host "4. Click 'Analyze' button"
Write-Host "5. View results:"
Write-Host "   - Hamming Distance"
Write-Host "   - Similarity Percentage"
Write-Host "   - Matching Positions"
Write-Host "   - Mismatching Positions"
Write-Host ""

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "=== FUNCTIONAL PROGRAMMING CONCEPTS ===" -ForegroundColor Blue
Write-Host ""

Write-Host "1. PURE FUNCTIONS (Processing.hs):" -ForegroundColor Yellow
Write-Host "   - No side effects"
Write-Host "   - Same input always produces same output"
Write-Host "   - Example: levenshtein algorithm"
Write-Host ""

Write-Host "2. RECURSION (Processing.hs):" -ForegroundColor Yellow
Write-Host "   - levenshtein uses recursive calls"
Write-Host "   - No loops, only recursion"
Write-Host ""

Write-Host "3. IMMUTABILITY (DataTypes.hs):" -ForegroundColor Yellow
Write-Host "   - DNASequence is a newtype (immutable)"
Write-Host "   - All functions return new values"
Write-Host ""

Write-Host "4. ALGEBRAIC DATA TYPES (DataTypes.hs):" -ForegroundColor Yellow
Write-Host "   - DNASequence { unDNA :: String }"
Write-Host "   - SimilarityResult { ... }"
Write-Host "   - BatchInput { ... }"
Write-Host ""

Write-Host "5. SEPARATION OF CONCERNS:" -ForegroundColor Yellow
Write-Host "   - Pure logic: Processing.hs"
Write-Host "   - Web interface: WebUI.hs"
Write-Host "   - CLI I/O: IOHandler.hs"
Write-Host "   - Output formatting: Report.hs"
Write-Host ""

Write-Host "6. TYPE CLASSES (Report.hs):" -ForegroundColor Yellow
Write-Host "   - Report type class for polymorphic output"
Write-Host ""

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "=== QUICK START (Copy these commands) ===" -ForegroundColor Green
Write-Host ""
Write-Host "# Build the project"
Write-Host "cabal build"
Write-Host ""
Write-Host "# Run Web UI"
Write-Host "cabal run dna-similarity-analyzer web"
Write-Host ""
Write-Host "# Then open browser to http://localhost:3000"
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Demo complete!" -ForegroundColor Green
Write-Host ""

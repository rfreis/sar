#!/bin/bash

# process_imports.sh - Process Pine Script files and resolve imports

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
IMPORTER_DIR="$PROJECT_DIR/pinescript-import"
IMPORTER_EXECUTABLE="$IMPORTER_DIR/target/release/pinescript-import"

echo "Processing Pine Script imports..."

# Check if executable exists
if [ ! -f "$IMPORTER_EXECUTABLE" ]; then
    echo "❌ Error: Pine Script importer not found!"
    echo "Please run: ./bin/build_importer.sh first"
    exit 1
fi

# Navigate to project directory
cd "$PROJECT_DIR"

echo "Processing files in directory: $(pwd)"

# Run the importer
echo "Running Pine Script import resolver..."
"$IMPORTER_EXECUTABLE"

# Check if processing was successful
if [ $? -eq 0 ]; then
    echo "✅ Import processing complete!"
    echo ""
    echo "📁 Processed files are available in the 'target/' directory:"
    
    # List the generated files
    if [ -d "target" ]; then
        find target -name "*.pine" -type f | while read -r file; do
            echo "  • $file"
        done
        echo ""
        echo "🎯 You can now copy these files to TradingView Pine Editor for testing!"
    else
        echo "⚠️  Warning: No target directory found. Check if processing completed correctly."
    fi
else
    echo "❌ Import processing failed!"
    exit 1
fi
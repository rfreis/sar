#!/bin/bash

# build_importer.sh - Build the Pine Script import resolver tool

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
IMPORTER_DIR="$PROJECT_DIR/pinescript-import"

echo "Building Pine Script import resolver..."

# Check if Rust is installed
if ! command -v cargo &> /dev/null; then
    echo "❌ Error: Rust is not installed!"
    echo "Please run: ./bin/install_rust.sh first"
    exit 1
fi

# Check if importer directory exists
if [ ! -d "$IMPORTER_DIR" ]; then
    echo "❌ Error: Pine Script importer directory not found at $IMPORTER_DIR"
    exit 1
fi

# Navigate to importer directory
cd "$IMPORTER_DIR"

echo "Building in directory: $(pwd)"

# Build the project
echo "Running cargo build --release..."
cargo build --release

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "✅ Build successful!"
    echo "Executable created at: $IMPORTER_DIR/target/release/pinescript-import"
else
    echo "❌ Build failed!"
    exit 1
fi
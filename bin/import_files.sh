#!/bin/bash

# import_files.sh - Main script to process Pine Script imports for TradingView

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🌲 Pine Script Import Processor"
echo "==============================="
echo ""

# Function to run a step
run_step() {
    local step_name="$1"
    local script_name="$2"
    local script_path="$SCRIPT_DIR/$script_name"
    
    echo "🚀 Step: $step_name"
    echo "Running: $script_name"
    echo ""
    
    if [ -f "$script_path" ]; then
        chmod +x "$script_path"
        "$script_path"
    else
        echo "❌ Error: Script not found: $script_path"
        exit 1
    fi
    echo ""
}

# Check command line arguments
if [ "$#" -eq 0 ]; then
    echo "Usage: $0 [all|install|build|process]"
    echo ""
    echo "Commands:"
    echo "  all     - Run all steps (install Rust, build importer, process files)"
    echo "  install - Install Rust toolchain only"
    echo "  build   - Build the importer tool only"
    echo "  process - Process Pine Script files only"
    echo ""
    exit 1
fi

case "$1" in
    "all")
        echo "Running all steps..."
        echo ""
        run_step "Installing Rust" "install_rust.sh"
        run_step "Building Importer" "build_importer.sh"
        run_step "Processing Imports" "process_imports.sh"
        echo "🎉 All steps completed successfully!"
        ;;
    "install")
        run_step "Installing Rust" "install_rust.sh"
        ;;
    "build")
        run_step "Building Importer" "build_importer.sh"
        ;;
    "process")
        run_step "Processing Imports" "process_imports.sh"
        ;;
    *)
        echo "❌ Error: Unknown command '$1'"
        echo "Use: $0 [all|install|build|process]"
        exit 1
        ;;
esac

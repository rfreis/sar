#!/bin/bash

# install_rust.sh - Install Rust toolchain for Pine Script import processing

set -e

echo "Installing Rust toolchain..."

# Check if Rust is already installed
if command -v cargo &> /dev/null; then
    echo "Rust is already installed!"
    cargo --version
    rustc --version
    exit 0
fi

# Install Rust using rustup
echo "Downloading and installing Rust..."
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

# Source the environment
echo "Setting up environment..."
source "$HOME/.cargo/env"

# Verify installation
echo "Verifying installation..."
cargo --version
rustc --version

echo "✅ Rust installation complete!"
echo "You may need to restart your terminal or run: source ~/.cargo/env"
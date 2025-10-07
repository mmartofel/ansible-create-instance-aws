#!/bin/bash

set -e  # Exit on error
echo "🔧 Installing Python 3.10 via Homebrew (if not already installed)..."
brew install python@3.10 || true

echo "🧹 Cleaning up existing virtual environment..."
rm -rf ./venv

echo "🌀 Creating a new Python 3.10 virtual environment..."
python3.10 -m venv ./venv
source ./venv/bin/activate

echo "⬆️ Installing packages required ..."
pip install --upgrade pip
pip install boto3 botocore
pip install packaging

echo "✅ Done!"
echo "🐍 Python version: $(python -V)"


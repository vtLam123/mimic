#!/bin/bash
# Post-installation script for Forget-MI on macOS
# Run this after conda environment creation completes

set -e

echo "======================================"
echo "Installing pip requirements..."
echo "======================================"

# List of pip packages needed after conda
pip install -q --no-deps \
    safetensors==0.4.5 \
    huggingface-hub==0.25.2 \
    wandb \
    spacy==3.7.2 \
    tensorboard==2.17.1 \
    cloudpathlib==0.19.0

echo "✅ Pip packages installed"

# Download spacy English model
echo ""
echo "======================================"
echo "Downloading spaCy English model..."
echo "======================================"
python -m spacy download en_core_web_sm -q

echo "✅ spaCy model downloaded"

echo ""
echo "======================================"
echo "Installation complete! ✅"
echo "======================================"
echo ""
echo "To activate environment:"
echo "  conda activate forgetmi-mac"
echo ""
echo "To run training:"
echo "  python training/forgetmi_partial.py --config config.yaml"
echo ""

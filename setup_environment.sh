#!/bin/bash

# Create virtual environment
python3 -m venv .venv

# Activate it
source .venv/bin/activate

# Upgrade pip
pip install --upgrade pip

# Install required packages
pip install numpy pandas scikit-learn matplotlib plotly torch streamlit

echo "Environment setup complete!"
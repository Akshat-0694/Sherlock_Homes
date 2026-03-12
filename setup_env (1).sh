#!/bin/bash
echo "============================================"
echo " Parallax x GDG Kurukshetra — ENV SETUP"
echo "============================================"

conda create -n EDU python=3.10 -y
source activate EDU || conda activate EDU

# Install PyTorch with CUDA 11.8 (change cu118→cpu if no GPU)
pip install torch torchvision --index-url https://download.pytorch.org/whl/cu118
pip install -r requirements.txt

echo ""
echo "Setup complete! Run: conda activate EDU"

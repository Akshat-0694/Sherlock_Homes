@echo off
echo ============================================
echo  Parallax x GDG Kurukshetra — ENV SETUP
echo ============================================

conda create -n EDU python=3.10 -y
call conda activate EDU

pip install torch torchvision --index-url https://download.pytorch.org/whl/cu118
pip install -r requirements.txt

echo.
echo Setup complete! Run: conda activate EDU
pause

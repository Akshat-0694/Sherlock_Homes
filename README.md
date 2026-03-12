# Sherlock_Homes
# Offroad Semantic Scene Segmentation
### Parallax × GDG Kurukshetra — The Mahabharat of Codes

**Model:** DeepLab V3 + EfficientNet-B4 Backbone  
**Framework:** TensorFlow 1.10.1  
**Dataset:** FalconEditor Digital Twin (Synthetic Desert)  
**Evaluation Metric:** Mean IoU (Intersection over Union)  
**Classes:** 10 semantic classes (Trees, Bushes, Grass, Rocks, Sky, etc.)

---

## Project Structure

```
project/
│
├── train.py                  # Training script
├── test.py                   # Evaluation script
├── config.yaml               # Model configuration
│
├── model_weights/            # Saved model checkpoints
│
├── dataset/                  # Training, validation, and test data
│   ├── train/
│   ├── val/
│   └── test/
│
├── results/                  # Predictions and metrics output
│
├── report.pdf                # Hackathon report
│
└── README.md                 # This file
```

---

## Environment Setup

### Prerequisites

- Python 3.x
- [Anaconda](https://www.anaconda.com/) or [Miniconda](https://docs.conda.io/en/latest/miniconda.html)
- Git
- GPU with CUDA support (recommended)

### Minimum System Requirements

| Requirement | Minimum | Recommended |
|---|---|---|
| RAM | 8GB | 16GB |
| Storage | 20GB free | 30GB+ |
| Internet | Stable | Stable |

### Step 1 — Setup the Conda Environment

**Windows:**
```bash
cd ENV_SETUP
setup_env.bat
```

**Linux / macOS:**
```bash
cd ENV_SETUP
bash setup_env.sh
```

This creates a conda environment named `EDU`.

### Step 2 — Activate the Environment

```bash
conda activate EDU
```

---

## Dataset Preparation

The dataset is sourced from the **Duality AI Falcon Digital Twin Platform** and contains pixel-accurate segmentation masks for 10 desert terrain classes.

### Class Mapping

| Falcon ID | Model ID | Class Name |
|---|---|---|
| 100 | 0 | Trees |
| 200 | 1 | Lush Bushes |
| 300 | 2 | Dry Grass |
| 500 | 3 | Dry Bushes |
| 550 | 4 | Ground Clutter |
| 600 | 5 | Flowers |
| 700 | 6 | Logs |
| 800 | 7 | Rocks |
| 7100 | 8 | Landscape |
| 10000 | 9 | Sky |

### Convert to TFRecord Format

DeepLab V3 requires data in TFRecord format. Run the notebook:

```bash
jupyter notebook CreateTfRecord.ipynb
```

This converts RGB images and segmentation masks into `train.tfrecords` and `test.tfrecords`.

---

## Training

Run the training script with optimized hyperparameters:

```bash
python train.py \
  --starting_learning_rate=0.00001 \
  --batch_norm_decay=0.997 \
  --crop_size=513 \
  --gpu_id=0 \
  --backbone=efficientnet_b4
```

### Key Hyperparameters

| Parameter | Value |
|---|---|
| Learning Rate | 0.00001 |
| Batch Norm Decay | 0.997 |
| Crop Size | 513 × 513 |
| Backbone | EfficientNet-B4 |
| Optimizer | SGD + Momentum |
| Output Stride | 16 |

Training outputs (logs, checkpoints) are saved to the `runs/` directory.  
Monitor training with TensorBoard:

```bash
tensorboard --logdir=runs/
```

---

## Testing & Evaluation

Run the test script on unseen images:

```bash
python test.py
```

This generates:
- Segmentation predictions
- Loss metrics
- Mean IoU score

> ⚠️ **Important:** Test images must NOT be used during training. Using test data for training will result in **disqualification**.

---

## Expected Outputs

After training and testing, the `results/` directory will contain:

- Predicted segmentation masks for test images
- Loss curve graphs
- Per-class and mean IoU scores
- Pixel accuracy metrics

### Benchmark Performance

| Metric | Benchmark | Optimized |
|---|---|---|
| Mean IoU | ~0.31 | ~0.74+ |
| Pixel Accuracy | ~72% | ~91% |
| Inference Speed | ~120ms | ~45ms |

---

## Submission

1. Ensure the following are present in your project folder:
   - `train.py`, `test.py`, `config.yaml`
   - `model_weights/`
   - `results/`
   - `report.pdf`
   - `README.md`

2. Compress everything:
   ```
   TeamName_OffroadSegmentation.zip
   ```

3. Upload to a **Private GitHub Repository**.

4. Add the following reviewers:

| Reviewer | GitHub |
|---|---|
| Syed Muhammad Maaz | [@Maazsyedm](https://github.com/Maazsyedm) |
| Rebekah Bogdanoff | [@rebekah-bogdanoff](https://github.com/rebekah-bogdanoff) |
| Evan Goldman | [@egold010](https://github.com/egold010) |

5. Fill in the submission form with your **Team Name**, **Final IoU Score**, and **GitHub Repository Link**.

---

## References

- Chen, L.C., et al. (2017). *Rethinking Atrous Convolution for Semantic Image Segmentation.* arXiv:1706.05587
- Duality AI. FalconCloud Digital Twin Platform — https://falcon.duality.ai
- TensorFlow 1.10.1 Documentation — https://www.tensorflow.org
- DeepLab V3 Implementation — https://github.com/sthalles/deeplab_v3

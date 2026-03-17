# Hướng Dẫn Cài Đặt Forget-MI trên macOS

## 📋 Yêu Cầu

- **macOS**: 10.15 hoặc mới hơn
- **Conda/Miniconda**: Đã cài đặt
- **Dung lượng ổ cứng**: Ít nhất 10GB

## ✅ Cài Đặt Bước Theo Bước

### 1. Clone/Download Repository

```bash
cd /your/project/path
# Repository đã có sẵn
```

### 2. Tạo Conda Environment

```bash
# Sử dụng file environment mới cho macOS
conda env create -f conda_environment_macos.yml

# Hoặc nếu muốn dùng tên khác
conda env create -f conda_environment_macos.yml -n forget-mi-custom
```

### 3. Activate Environment

```bash
conda activate forgetmi-mac
```

**Hoặc** nếu bạn đặt tên khác:

```bash
conda activate forget-mi-custom
```

### 4. Cài Đặt Pip Packages

Sau khi conda environment được tạo xong, chạy script cài đặt pip packages:

```bash
# Cách 1: Chạy script tự động (khuyên dùng)
bash install_pip_packages.sh

# Cách 2: Cài bằng tay
pip install -q --no-deps \
    safetensors==0.4.5 \
    huggingface-hub==0.25.2 \
    wandb \
    spacy==3.7.2 \
    tensorboard==2.17.1 \
    cloudpathlib==0.19.0

python -m spacy download en_core_web_sm
```

### 5. Kiểm Tra Cài Đặt

```bash
python -c "import torch; print(f'PyTorch: {torch.__version__}'); print(f'CUDA: {torch.cuda.is_available()}')"
```

**Output dự kiến:**

```
PyTorch: 2.x.x
CUDA: False  (This is normal on macOS - it will use Metal/CPU)
```

---

## 🚀 Chạy Training

```bash
# 1. Đảm bảo environment được activate
conda activate forgetmi-mac

# 2. Chuyển đến thư mục project
cd /path/to/Forget-MI-main

# 3. Chạy training
python training/forgetmi_partial.py --config config.yaml
```

---

## 📊 Cấu Hình mặc định (từ config.yaml)

```yaml
Unlearning dataset: 10% (674 samples)
Retained dataset: 90% (6,068 samples)
Base model: ./models/forgetme/training_original_model
Retrained model: ./models/model_retrained_10per
Unlearning epochs: 30
Max seq length: 320
Batch size: 16
```

Để thay đổi, chỉnh sửa file `config.yaml`.

---

## ⚠️ Ghi Chú cho macOS

### Performance

- **CPU Training**: Chậm hơn GPU 10-100x
- **Metal GPU** (M1/M2/M3): PyTorch sẽ tự động sử dụng nếu có

### Kiểm Tra GPU Metal

```bash
python -c "import torch; print(torch.backends.mps.is_available())"
```

- `True`: Metal GPU available (nhanh hơn)
- `False`: Sẽ dùng CPU

### Cách Tối Ưu Hóa

1. **Giảm batch size** để tiết kiệm bộ nhớ:

   ```bash
   python training/forgetmi_partial.py --config config.yaml --unlearn_batch_size 8 --eval_batch_size 8
   ```

2. **Giảm số workers**:

   ```bash
   python training/forgetmi_partial.py --config config.yaml --num_cpu_workers 2
   ```

3. **Giảm epochs** để test nhanh:
   ```bash
   python training/forgetmi_partial.py --config config.yaml --unlearn_epochs 5
   ```

---

## 🐛 Troubleshooting

### Lỗi: "No module named 'torch'"

```bash
# Cài lại PyTorch
conda install pytorch::pytorch -c pytorch
```

### Lỗi: "ImportError: spacy"

```bash
pip install spacy==3.7.2
python -m spacy download en_core_web_sm
```

### Lỗi: "No space left on device"

Giải phóng dung lượng ổ cứng (models có kích thước ~1.7GB)

### Chương trình chạy rất chậm

- Kiểm tra xem đang dùng CPU hay GPU: `torch.device("cuda" if torch.cuda.is_available() else "cpu")`
- Giảm batch size hoặc num_workers

---

## 📝 File Environment Details

**conda_environment_macos.yml** chứa:

✅ **Essential**

- PyTorch (CPU-optimized for macOS)
- Transformers
- NumPy, Pandas, SciPy
- Scikit-learn, Scikit-image

✅ **Medical Imaging**

- PyDICOM (for X-ray processing)

✅ **Utilities**

- Jupyter, IPython
- Matplotlib, Pillow
- YAML, TensorBoard

✅ **NLP**

- Spacy
- Hugging Face Hub

---

## 🎯 Tóm Tắt Lệnh Cần Nhớ

```bash
# Cài đặt
conda env create -f conda_environment_macos.yml

# Activate environment
conda activate forgetmi-mac

# Chạy training
python training/forgetmi_partial.py --config config.yaml

# Kiểm tra GPU availability
python -c "import torch; print(torch.device('cuda' if torch.cuda.is_available() else 'cpu'))"
```

---

## ❓ Câu Hỏi Thường Gặp

**Q: Tại sao không dùng GPU?**
A: macOS dùng Metal, không CUDA. PyTorch sẽ tự động sử dụng Metal nếu có.

**Q: Mất bao lâu để training?**
A: Phụ thuộc vào máy (M1/M2 mất ~1-2 giờ/epoch, CPU mất >10 giờ/epoch).

**Q: Có thể dùng file environment cũ không?**
A: Được, nhưng sẽ gặp lỗi Linux-specific packages. File `conda_environment_macos.yml` tối ưu hơn.

---

Chúc bạn cài đặt thành công! 🎉

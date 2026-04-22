# Integrated Gradients

Repo này dùng để chạy demo **Integrated Gradients** cho mô hình ảnh Inception v1, kèm notebook mẫu và thư viện tính attribution/visualization.

Phiên bản trong repo đã được chỉnh lại để:
- chạy bằng **Docker**
- mở được bằng **VS Code Dev Containers**
- dùng **Python 3.7 + TensorFlow 1.15.5**

## Nội dung chính

- `ig_inception.ipynb`: notebook demo chính, chạy được ngay
- `ig-bert.ipynb`: notebook BERT, cần cung cấp thêm SavedModel bên ngoài
- `IntegratedGradients/`: phần cài đặt thuật toán Integrated Gradients
- `VisualizationLibrary/`: các hàm visualize attribution
- `InceptionModel/`: graph `.pb` và label của Inception v1
- `Images/`: ảnh mẫu để test

## Yêu cầu

Để chạy theo cách được khuyến nghị, máy cần có:

- Docker Desktop
- Git
- VS Code

Nếu dùng VS Code thì nên cài thêm extension:

- `Dev Containers`
- `Python`
- `Jupyter`

## Cách chạy nhanh bằng Docker

Clone repo:

```bash
git clone <URL_REPO_CUA_BAN>
cd Integrated-Gradients
```

Build và chạy container:

```bash
docker compose up --build -d
```

Sau khi container chạy xong, mở:

```text
http://localhost:8888
```

Jupyter Notebook sẽ chạy trong container và mount trực tiếp source code từ máy host vào `/workspace`.

## Chạy bằng VS Code

Mở thư mục repo bằng VS Code, sau đó:

1. Nhấn `Ctrl+Shift+P`
2. Chọn `Dev Containers: Reopen in Container`

Nếu VS Code hỏi chọn interpreter/kernel, chọn:

```text
Python 3.7.17 /usr/local/bin/python
```

Không chọn interpreter `Python 3.9.x /usr/bin/python3`.

Nếu vừa sửa `Dockerfile`, `docker/requirements.txt` hoặc `docker-compose.yml`, nên rebuild lại container:

```text
Dev Containers: Rebuild and Reopen in Container
```

## Cách chạy notebook mẫu

Notebook nên chạy đầu tiên là:

```text
ig_inception.ipynb
```

Flow chuẩn:

1. mở `ig_inception.ipynb`
2. chọn kernel `Python 3.7.17 /usr/local/bin/python`
3. `Restart Kernel`
4. `Run All`

Notebook này dùng sẵn:

- graph Inception tại `./InceptionModel/tensorflow_inception_graph.pb`
- labels tại `./InceptionModel/imagenet_comp_graph_label_strings.txt`
- ảnh mẫu trong thư mục `./Images`

## Notebook BERT

`ig-bert.ipynb` không chạy full ngay sau khi clone repo vì còn cần:

- một **BERT SavedModel directory**
- đường dẫn `SAVED_MODEL_PATH` trỏ tới model đó

Tokenizer đã có sẵn trong repo:

```text
./BertModel/bert_tokenizer.pkl
```

## Dừng môi trường

Dừng container:

```bash
docker compose down
```

Nếu chỉ sửa file `.py` hoặc `.ipynb` thì **không cần rebuild**. Container sẽ thấy thay đổi ngay vì source code đang được mount trực tiếp.

Chỉ cần build lại khi thay đổi:

- `Dockerfile`
- `docker/requirements.txt`
- `docker-compose.yml`

## Lỗi thường gặp

### 1. VS Code báo thiếu `glibc >= 2.28`

Repo này đã chuyển sang base image mới hơn để VS Code Server attach được. Nếu vẫn gặp lỗi, rebuild container:

```bash
docker compose down
docker compose up --build -d
```

### 2. Notebook bắt chọn kernel

Chọn đúng:

```text
Python 3.7.17 /usr/local/bin/python
```

### 3. TensorFlow lỗi liên quan `protobuf`

Repo đã pin:

```text
protobuf==3.20.3
```

Nếu container cũ vẫn lỗi, chạy lại:

```bash
docker compose down
docker compose up --build -d
```

## Tham khảo

- Paper: [Axiomatic Attribution for Deep Networks](http://proceedings.mlr.press/v70/sundararajan17a/sundararajan17a.pdf)
- Slide: [ICML slides](https://github.com/ankurtaly/Integrated-Gradients/tree/master/icml_slides.pdf)
- Hướng dẫn ý tưởng tổng quát: [howto.md](./howto.md)

## Ghi chú

- Môi trường hiện tại ưu tiên cách chạy bằng Docker thay vì cài tay trên máy host.
- Jupyter trong container đang mở không cần token; chỉ nên dùng trong môi trường local hoặc mạng nội bộ tin cậy.

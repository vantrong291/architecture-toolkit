# architecture-toolkit (Docker image)

Docker image phục vụ dựng tài liệu kiến trúc/C4 và sơ đồ hoá, được build từ `node:20-bookworm-slim`.

## Thành phần có sẵn
- **Structurizr CLI**: tải từ GitHub release và cài vào `/opt/structurizr-cli`, có symlink `structurizr-cli` trong PATH.
- **LikeC4**: cài global qua npm.
- **Log4brains**: cài global qua npm.
- **Graphviz** và **OpenJDK 17**: phục vụ render diagram và chạy Structurizr.

## Biến môi trường
- `STRUCTURIZR_HOME=/opt/structurizr-cli`

## Build image
```bash
docker build -t architecture-toolkit:latest .
```

## Chạy container
```bash
docker run --rm -it -v "$PWD":/work architecture-toolkit:latest
```

`/work` là thư mục làm việc mặc định trong container.

## Kiểm tra nhanh phiên bản
```bash
structurizr-cli version
likec4 --version
log4brains --version
dot -V
```

## Cập nhật phiên bản tool
Sửa các ARG trong `Dockerfile`:
- `STRUCTURIZR_VERSION`
- `LIKEC4_VERSION`
- `LOG4BRAINS_VERSION`

Sau đó build lại image.

## Gợi ý sử dụng
- Tạo diagram C4 với Structurizr hoặc LikeC4 trong thư mục project của bạn và mount vào `/work`.
- Dùng Log4brains để tạo/duy trì tài liệu kiến trúc (ADR).

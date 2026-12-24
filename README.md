# Rust + cargo-xwin CI Dockerfile

用於 GitLab CI（Linux Docker Runner）執行 Rust 專案的 `lint`、`test`、Windows MSVC 交叉編譯（`x86_64-pc-windows-msvc`）與發佈打包。

## Base Docker Image

* [rust:1.100-bookworm](https://hub.docker.com/_/rust/)（可透過 `--build-arg RUST_VERSION=...` 覆寫）

## 內建工具與環境

* **Rust 工具鏈**：`rustfmt`、`clippy`、`x86_64-pc-windows-msvc` target、`cargo-xwin`
* **交叉編譯工具**：`clang`、`lld`、`llvm`（含 `clang-cl`、`lld-link`、`llvm-rc`）
* **Windows CRT / SDK 快取**：預先下載並快取於 `/opt/xwin-cache`（`XWIN_CACHE_DIR=/opt/xwin-cache`）
* **Linux 測試依賴**：`pkg-config`、`libgtk-3-dev`、`libayatana-appindicator3-dev`、`libxdo-dev`（支援 `tray-icon`）
* **打包工具**：`zip`、`jq`

## 建置方式

```bash
docker build -t vswteam/rust-xwin:1.100 .
```

指定 Rust 版本：

```bash
docker build --build-arg RUST_VERSION=1.100-bookworm -t vswteam/rust-xwin:1.100 .
```

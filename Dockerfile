ARG RUST_VERSION=1.100-bookworm
FROM rust:${RUST_VERSION}

# 1. 安裝 Linux 測試依賴 (tray-icon 需 GTK3 / AppIndicator / xdo)
#    + 交叉編譯工具 (clang / lld / llvm)
#    + CI 打包工具 (zip / jq)
RUN apt-get update && apt-get install -y --no-install-recommends \
        pkg-config \
        libgtk-3-dev \
        libayatana-appindicator3-dev \
        libxdo-dev \
        clang \
        lld \
        llvm \
        zip \
        jq \
    && rm -rf /var/lib/apt/lists/*

# 2. 安裝 rustfmt / clippy、Windows MSVC target 與 cargo-xwin
RUN rustup component add rustfmt clippy \
    && rustup target add x86_64-pc-windows-msvc \
    && cargo install --locked cargo-xwin \
    && rm -rf /usr/local/cargo/registry/cache /usr/local/cargo/registry/src

# 3. 預先透過 cargo-xwin 下載並快取 Windows CRT / SDK（同時驗證交叉編譯環境）
ENV XWIN_CACHE_DIR=/opt/xwin-cache
RUN mkdir -p "${XWIN_CACHE_DIR}" \
    && cargo new --bin /tmp/xwin-warmup \
    && cargo xwin build --manifest-path /tmp/xwin-warmup/Cargo.toml --target x86_64-pc-windows-msvc \
    && rm -rf /tmp/xwin-warmup \
    && chmod -R a+rX "${XWIN_CACHE_DIR}"

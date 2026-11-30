#!/bin/bash -e

on_chroot << 'EOF'
set -e
export RUSTUP_HOME=/opt/rustup CARGO_HOME=/opt/cargo
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \
    | sh -s -- -y --profile minimal --component rustfmt,clippy --no-modify-path \
        --default-toolchain 1.100.0
/opt/cargo/bin/rustup target add thumbv8m.main-none-eabihf
chmod -R a+rX /opt/rustup /opt/cargo
# TODO: remove once raylib-rs stops linking -lGLdispatch (raylib-rs/raylib-rs#358)
ln -sf libGLdispatch.so.0 /usr/lib/aarch64-linux-gnu/libGLdispatch.so
EOF

install -m 644 files/rust.sh "${ROOTFS_DIR}/etc/profile.d/rust.sh"

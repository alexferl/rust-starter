# syntax=docker/dockerfile:1

# Alpine's default target is musl, which links statically. Building on the
# target platform keeps rustc and the target libc in sync without a cross
# toolchain.
FROM rust:1.100.1-alpine AS builder
WORKDIR /build

COPY Cargo.toml Cargo.lock ./
RUN --mount=type=cache,target=/usr/local/cargo/registry \
    cargo fetch --locked

COPY src ./src

RUN --mount=type=cache,target=/usr/local/cargo/registry \
    --mount=type=cache,target=/build/target \
    cargo build --release --locked && \
    cp target/release/app /app

# Distroless static includes CA certificates and a nonroot user, and has no
# shell or package manager to widen the attack surface.
FROM gcr.io/distroless/static-debian13:nonroot

COPY --from=builder /app /app

USER nonroot:nonroot

ENTRYPOINT ["/app"]

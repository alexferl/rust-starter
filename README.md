# rust-starter

[![CI](https://github.com/alexferl/rust-starter/actions/workflows/test.yaml/badge.svg)](https://github.com/alexferl/rust-starter/actions/workflows/test.yaml)
[![Coverage](https://coveralls.io/repos/github/alexferl/rust-starter/badge.svg?branch=master)](https://coveralls.io/github/alexferl/rust-starter?branch=master)
[![Release](https://img.shields.io/github/v/release/alexferl/rust-starter)](https://github.com/alexferl/rust-starter/releases/latest)

A minimalistic, batteries-included Rust starter.

Includes:

- [rustfmt](https://github.com/rust-lang/rustfmt) formatting
- [Clippy](https://doc.rust-lang.org/clippy/) linting
- [cargo-llvm-cov](https://github.com/taiki-e/cargo-llvm-cov) test coverage uploaded to [Coveralls](https://coveralls.io)
- [cargo-audit](https://rustsec.org) vulnerability scanning
- [CodeQL](https://codeql.github.com) analysis
- [pre-commit](https://pre-commit.com) hooks
- Multi-stage, distroless-style [Dockerfile](Dockerfile)

## Requirements

- Rust 1.88+ (via [rustup](https://rustup.rs), with the `rustfmt`, `clippy`, and `llvm-tools-preview` components)
- [pre-commit](https://pre-commit.com)
- Docker (optional, for building images)

## Using

```shell
git clone https://github.com/alexferl/rust-starter.git myapp
cd myapp
make dev
```

See which other commands are available with:

```shell
make help
```

## CI

| Workflow | Description |
| --- | --- |
| `lint` | Runs `cargo fmt` and `clippy` |
| `test` | Runs tests on stable and beta with coverage |
| `audit` | Audits dependencies with `cargo audit` |
| `pre-commit` | Runs all pre-commit hooks |
| `codeql` | Static security analysis |
| `release` | Creates a GitHub Release when a `v*.*.*` tag is pushed |

## License

[MIT](LICENSE)

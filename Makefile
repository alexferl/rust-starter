.DEFAULT_GOAL := help

.PHONY: help dev run build test cover cover-html fmt lint pre-commit audit update-deps docker-build docker-run

TESTFLAGS := --all-features --locked
CARGO_LLVM_COV_VERSION := 0.9.4
CARGO_AUDIT_VERSION := 0.23.0

help:
	@echo "make dev"
	@echo "	setup development environment"
	@echo "make run"
	@echo "	run application"
	@echo "make build"
	@echo "	build release binary"
	@echo "make test"
	@echo "	run all tests"
	@echo "make cover"
	@echo "	run tests and generate coverage report"
	@echo "make cover-html"
	@echo "	run tests and open coverage HTML report"
	@echo "make fmt"
	@echo "	fix code format issues"
	@echo "make lint"
	@echo "	run format and lint checks"
	@echo "make pre-commit"
	@echo "	run pre-commit hooks"
	@echo "make audit"
	@echo "	audit dependencies for vulnerabilities"
	@echo "make update-deps"
	@echo "	update dependencies"
	@echo "make docker-build"
	@echo "	build docker image"
	@echo "make docker-run"
	@echo "	run docker image"

check-pre-commit:
ifeq (, $(shell which pre-commit))
	$(error "pre-commit not in $(PATH), pre-commit (https://pre-commit.com) is required")
endif

check-cargo-llvm-cov:
ifeq (, $(shell which cargo-llvm-cov))
	$(error "cargo-llvm-cov not in $(PATH), install it with 'cargo install cargo-llvm-cov --version $(CARGO_LLVM_COV_VERSION) --locked'")
endif

check-cargo-audit:
ifeq (, $(shell which cargo-audit))
	$(error "cargo-audit not in $(PATH), install it with 'cargo install cargo-audit --version $(CARGO_AUDIT_VERSION) --locked'")
endif

dev: check-pre-commit
	cargo install cargo-llvm-cov --version $(CARGO_LLVM_COV_VERSION) --locked
	cargo install cargo-audit --version $(CARGO_AUDIT_VERSION) --locked
	pre-commit install

run:
	cargo run

build:
	cargo build --release --locked

test:
	cargo test $(TESTFLAGS)

cover: check-cargo-llvm-cov
	cargo llvm-cov $(TESTFLAGS) --remap-path-prefix --ignore-filename-regex 'tests/' --lcov --output-path lcov.info

cover-html: check-cargo-llvm-cov
	cargo llvm-cov $(TESTFLAGS) --remap-path-prefix --ignore-filename-regex 'tests/' --html --open

fmt:
	cargo fmt --all

lint:
	cargo fmt --all --check
	cargo clippy --all-targets $(TESTFLAGS) -- -D warnings

pre-commit: check-pre-commit
	pre-commit run --all-files

audit: check-cargo-audit
	cargo audit

update-deps:
	cargo update

docker-build:
	docker build -t app .

docker-run:
	docker run --name app --rm app

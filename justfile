dev:
    just fetch
    just fmt
    just lint
    just test

fetch:
    cargo fetch

fmt *ARGS:
    cargo fmt {{ARGS}}

lint *ARGS:
    cargo clippy --all-targets --all-features {{ARGS}}

test *ARGS:
    cargo test --all-features {{ARGS}}

doc:
    RUSTDOCFLAGS="--cfg docsrs" cargo +nightly doc --open --no-deps --all-features

ci-rust:
    just fmt -- --check
    just lint -- -D warnings
    just test

install:
    cargo install --path cli

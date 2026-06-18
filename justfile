dev:
    just fmt
    just lint
    just test

fmt *ARGS:
    cargo fmt --all {{ ARGS }}

lint *ARGS:
    cargo clippy --workspace --all-features --all-targets {{ ARGS }}

test *ARGS:
    cargo test --workspace --all-features --all-targets {{ ARGS }}

bench *ARGS:
    cargo bench --all-features {{ ARGS }}

doc:
    RUSTDOCFLAGS="--cfg docsrs" cargo +nightly doc --open --no-deps --all-features

ci:
    cargo fmt --all --check
    cargo clippy --workspace --all-features --all-targets -- -D warnings
    just test

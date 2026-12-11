# pi monorepo: common build and run operations.
# `just --list` shows the recipes; `just <recipe> [args]` runs one.

# Default: format, lint and typecheck the repo (what pre-commit runs).
default: run

# Install dependencies, without lifecycle scripts.
install:
    npm install --ignore-scripts

# Full local setup: install, then hydrate the gitignored model data.
setup: install models

# Build every package's dist/ (tests that import built packages need it).
build:
    npm run build

# Format, lint, check pinned/runtime deps, entry graphs, install lock, types.
check:
    npm run check

# Run the packages/* test suite in an isolated environment, without API keys.
test:
    ./test.sh

# Run the repo scripts' own tests.
test-scripts:
    npm run test:scripts

# Hydrate the gitignored model data (packages/ai/src/providers/data/).
models:
    npm run hydrate:model-data

# Remove build output (dist/).
clean:
    npm run clean

# Run the pi CLI from source, no build needed; extra args go to the CLI.
run *args:
    node --import ./packages/coding-agent/src/experimental/source-resolver.ts packages/coding-agent/src/cli.ts {{args}}

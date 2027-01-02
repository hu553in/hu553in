# Development

Requires Make, Bun, `lefthook`, `actionlint`, and `shellcheck`.

```bash
make check
```

Run `make check-fix` to format files and rerun checks. For optional Git hooks, install Cocogitto
(`cog`) and run `lefthook install`.

## Generated profile assets

CI generates assets after checks pass on pushes to `main`, the daily schedule, and manual runs on
`main`. Pull requests only run checks. Local `make check` does not generate or publish assets. Both
publish steps verify that the commit is still the head of `main`.

- The contribution animation publishes to `snake-output` using `GITHUB_TOKEN`.
- The ASCII card publishes to `ascii-profile-card-output` using `ASCII_PROFILE_CARD_PAT` (inputs
  live in `.github/workflows/ci.yml`).

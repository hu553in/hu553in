# Development

Requires Make, Bun, `lefthook`, `actionlint`, `shellcheck`, and `cog`. After cloning, install the
Git hooks.

```bash
lefthook install
```

Run `make check` to run all local checks, or `make check-fix` to format files and rerun them.

## Generated profile assets

The CI workflow generates assets after checks pass on pushes to `main`, the daily schedule, and
manual runs on `main`. Pull requests only run checks. Local `make check` does not generate or
publish assets.

- The contribution animation is published to `snake-output` using `GITHUB_TOKEN`.
- The ASCII card is published to `ascii-profile-card-output` using the `ASCII_PROFILE_CARD_PAT`
  repository secret. Its content and action inputs live in `.github/workflows/ci.yml`.

The image URLs in `README.md` must match those output branches and filenames.

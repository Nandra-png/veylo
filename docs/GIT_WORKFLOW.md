# Branch model

Veylo keeps a release branch and an integration branch.

```text
main            release only, tagged
└── dev         integration, always analyze + test green
    ├── feat/<feature>       new behaviour
    ├── fix/<bug>            corrections
    ├── test/<scope>         coverage
    ├── docs/<scope>         documentation
    ├── style/<scope>        formatting, tokens, layout polish
    └── chore/<scope>        tooling, config, housekeeping
```

## Rules

- Branch from `dev`, never from `main`.
- Merge feature branches into `dev` with `--no-ff` so the feature stays visible in history.
- `main` only receives merges from `dev`, and every merge to `main` gets a tag.
- A branch reaches `dev` only after `flutter analyze` prints no issues and `flutter test` passes.
- A branch reaches `main` only after `flutter build apk --debug` produced an APK in this session.
- Delete a feature branch only after its merge commit exists on `dev`.

## Commit format

```text
<type> [NA]: <short description>
```

Types: `feat`, `fix`, `style`, `test`, `docs`, `chore`, `refactor`, `merge`.

Examples:

```text
feat [NA]: accept shared text and links from other apps
test [NA]: cover url and message analyzer signals
merge [NA]: android share intake into dev
```

## Release

```bash
git checkout dev
flutter analyze
flutter test
flutter build apk --debug
git checkout main
git merge --no-ff dev -m "chore [NA]: release v0.2.0"
git tag -a v0.2.0 -m "Veylo 0.2.0 Android MVP"
git push origin main --tags
```

## What is not automated yet

No CI workflow runs on push. The verification gate above is executed manually and its output is the only claim of health for a branch.

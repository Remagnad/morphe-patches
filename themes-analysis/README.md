# Xiaomi Themes APK research workspace

This workspace analyzes the two Global Theme Manager APKs published in this repository's release:

- **3.0.2.23** — version code 3000223
- **3.0.2.34** — version code 3000234

Release: https://github.com/Remagnad/morphe-patches/releases/tag/xiaomi-themes-app

## How analysis runs

The GitHub Actions workflow **Analyze Xiaomi Themes APKs** downloads both APK assets directly from the release. No manual upload or external file host is required.

The workflow verifies each downloaded APK against the SHA-256 digest recorded in the release metadata:

- 3.0.2.23: 40e9db5dd465159b42d4c4a1931a7dae929e546d39ec8da5ed18b749bf349a4d
- 3.0.2.34: 59c2b235476400fd389fae0159fc14ecf736906e9aa7f1bd16060e9bbefc6949

It then decompiles both APKs with JADX, indexes each build, and generates a side-by-side report.

## Run it

The workflow runs automatically when its workflow file or either analysis script changes on the pastel-de-flango branch. It can also be started manually from:

GitHub → Actions → Analyze Xiaomi Themes APKs → Run workflow → branch pastel-de-flango.

## Output

Each run is archived under:

    themes-analysis/reports/run-<run-id>/

Expected contents:

- 3.0.2.23/report.md — package metadata and manifest/component findings.
- 3.0.2.23/manifest-components.csv — filtered component declarations, alias targets, exported states, permissions, and intent filters.
- 3.0.2.23/dex-keyword-hits.txt — relevant DEX strings.
- 3.0.2.23/source-code-index.txt — source locations from JADX output.
- 3.0.2.23/resource-path-index.txt — relevant APK paths.
- The same files for 3.0.2.34.
- comparison.md — added/removed components, changed manifest declarations, and version-specific DEX/source/resource matches.

Reports are committed to this branch and also uploaded as a GitHub Actions artifact. The original APKs and complete decompiled source trees are not committed or uploaded as artifacts; they exist only on the temporary runner during analysis.

## Investigation goals

1. Determine exactly how the Tester alias differs between the two builds.
2. Find the classes and methods behind MTZ selection and parsing.
3. Identify local resource/catalogue write operations.
4. Distinguish persistent local import from temporary preview/composite application.
5. Find any import entry point separate from the legacy Tester.
6. Record component export state and required permissions rather than assuming that a resolved intent can be launched externally.

The analysis is static and read-only. It does not modify either APK, patch DRM/license checks, or claim that a string match proves a reachable runtime code path.

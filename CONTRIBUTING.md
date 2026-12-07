# Contributing to DPIC

Contributions to **DPIC** (Flutter + Sphinx) are welcome. Follow these guidelines to keep changes clean and consistent.

## Development Workflow

1. Create a feature or fix branch from the main branch.
2. Make your changes in `lib/` (Flutter) and/or `docs/` (Sphinx sources/scripts).
3. Rebuild documentation if needed (`make docs-html` or `make docs-json`).
4. Run static analysis and tests before opening a pull request:

```bash
flutter pub get
make flutter-analyze
flutter test
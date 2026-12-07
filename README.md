# DPIC

An educational book reader built with **Flutter** and **Sphinx** documentation.

## Overview

DPIC pairs Sphinx-generated educational documentation with a Flutter reader interface, using `flutter_inappwebview` for web rendering and `Makefile` targets to streamline documentation builds, asset conversion, and Flutter workflows.

## Project Structure

- `docs/` — Sphinx documentation sources, build scripts (`_script/rst_to_json.py`), and generated output (`docs/_build/html/`).
- `lib/` — Flutter application source code and feature modules.
- `linux/` — Linux desktop runner and build configuration.
- `test/` — Widget and unit tests.
- `Makefile` — Automation targets for Sphinx documentation and Flutter tasks.
- `pubspec.yaml` — Flutter dependencies, SDK constraints (`^3.8.1`), and bundled assets (`docs/_build/html/`).

## Getting Started

### Prerequisites

- Flutter SDK (`^3.8.1`)
- Python 3 and Sphinx (for building documentation)
- `make`

### Install Dependencies

```bash
flutter pub get
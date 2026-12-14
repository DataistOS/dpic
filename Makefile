# Path: Makefile
#
# Root Makefile for DPIC (Flutter + Sphinx documentation).
# Orchestrates documentation builds, JSON conversion, Flutter workflows,
# and build artifact cleanup from the repository root.

# ==============================================================================
# Configuration Variables
# ==============================================================================

# Root directory containing Sphinx sources and build scripts.
DOCS_DIR := docs/sphinx

# Output directory for single-version Sphinx HTML documentation.
BUILD_HTML_DIR := $(DOCS_DIR)/_build/html

# Flutter CLI executable (override via environment or CLI if needed).
FLUTTER ?= flutter

# Python 3 executable used for documentation conversion scripts.
PYTHON ?= python3

# ==============================================================================
# Phony Targets
# ==============================================================================

.PHONY: help build-all build-all-log build-multiversion \
	docs-json docs-html docs-multiversion docs-log \
	flutter-pub flutter-analyze flutter-run clean-build

# ==============================================================================
# Default & Help Targets
# ==============================================================================

# Prints available Make targets and their descriptions (default target).
help:
	@echo "Available targets:"
	@echo "  make build-all          Run 'make build-all' inside $(DOCS_DIR)/"
	@echo "  make build-all-log      Run 'make build-all-log' inside $(DOCS_DIR)/"
	@echo "  make build-multiversion Run 'make build-multiversion' inside $(DOCS_DIR)/"
	@echo "  make docs-json          Run rst_to_json.py inside $(DOCS_DIR)/"
	@echo "  make docs-html          Build single HTML in $(BUILD_HTML_DIR)"
	@echo "  make docs-multiversion  Alias for 'make build-multiversion'"
	@echo "  make docs-log           Run 'make build-all-log' inside $(DOCS_DIR)/"
	@echo "  make flutter-pub        Run 'flutter pub get' at root"
	@echo "  make flutter-analyze    Run 'flutter analyze' at root"
	@echo "  make flutter-run        Run 'flutter run' at root"
	@echo "  make clean-build        Clean Flutter build/ and $(DOCS_DIR)/_build/"

# ==============================================================================
# Documentation Targets
# ==============================================================================

# Runs the full documentation build target inside $(DOCS_DIR).
build-all:
	@$(MAKE) -C $(DOCS_DIR) build-all

# Runs the logged full documentation build target inside $(DOCS_DIR).
build-all-log:
	@$(MAKE) -C $(DOCS_DIR) build-all-log

# Builds multi-version documentation inside $(DOCS_DIR).
build-multiversion:
	@$(MAKE) -C $(DOCS_DIR) build-multiversion

# Converts reStructuredText (.rst) sources to JSON via rst_to_json.py.
docs-json:
	@$(PYTHON) $(DOCS_DIR)/_script/rst_to_json.py

# Builds standalone HTML documentation into $(BUILD_HTML_DIR).
docs-html:
	@$(MAKE) -C $(DOCS_DIR) html

# Alias for build-multiversion.
docs-multiversion: build-multiversion

# Alias running build-all-log inside $(DOCS_DIR).
docs-log:
	@$(MAKE) -C $(DOCS_DIR) build-all-log

# ==============================================================================
# Flutter & Maintenance Targets
# ==============================================================================

# Fetches Flutter and Dart package dependencies at the project root.
flutter-pub:
	@$(FLUTTER) pub get

# Runs static analysis on the Flutter project at the root.
flutter-analyze:
	@$(FLUTTER) analyze

# Launches the Flutter application from the project root.
flutter-run:
	@$(FLUTTER) run

# Removes generated Flutter build directories, .dart_tool, and Sphinx build output.
clean-build:
	@rm -rf build .dart_tool $(DOCS_DIR)/_build
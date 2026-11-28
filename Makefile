# Build and check the placeholder for PyPI. Upload steps are in PUBLISH.md.
.PHONY: deps build check clean

# Installs `build` and `twine` into the active environment, only if they are missing.
deps:
	@python -c "import build, twine" 2>/dev/null || python -m pip install build twine

build: clean deps
	python -m build

check: build
	python -m twine check dist/*

clean:
	rm -rf dist build src/*.egg-info

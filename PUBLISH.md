# Publishing the placeholder

Goal: reserve the name `eptakode` on public PyPI, then yank the release so installers skip it.
Nothing of the real SDK goes here.

## 1. PyPI package `eptakode`

1. Activate your virtual environment. `make check` installs `build` and `twine` into it if they are missing
   (or run `make deps` or `python -m pip install build twine` yourself).
2. `make check` (builds `dist/` and runs `twine check`).
3. Upload with your PyPI account or API token: `python -m twine upload dist/*`
4. On the release page (pypi.org/manage/project/eptakode/releases/), open Options for `0.0.0` and
   click Yank, with a short reason such as "placeholder".

The version is `0.0.0` on purpose: it is lower than any real SDK version, so pip never prefers it over
the private index.

## 2. Replace the old public docs on Read the Docs

The `docs/` folder here is a one-page Sphinx project saying the docs are private. Read the Docs builds
`latest` from the repository's default branch, and `latest` is the only version.

1. Push this folder to a repository (private is fine) on the default branch.
2. In each Read the Docs project (`eptalights`, `eptakode`): Admin > Settings, point the repository
   URL at this repository, keep the default branch, then Builds > Build version for `latest`.
3. Open the project's docs URL and check it shows the placeholder, not the old docs.
4. If Read the Docs lets you deactivate the default version, you can do that instead; deactivating
   removes the docs.

The page carries a `noindex` meta tag, so search engines should drop it. Old copies already in search
caches and web archives are not removed by this.

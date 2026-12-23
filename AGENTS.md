# AGENTS.md

MuseScore Studio: a C++20/Qt 6 notation app in `src/` (namespace `mu::<module>`)
on top of the shared Muse Framework (`muse/`, git submodule). Before contributing
with AI assistance, read [AI_POLICY.md](AI_POLICY.md) and [CONTRIBUTING.md](CONTRIBUTING.md):
an unfinished checklist or a change without a discussed issue gets closed.

## Check your change

```sh
cmake -S . -B build/debug -GNinja -DCMAKE_BUILD_TYPE=Debug -DCMAKE_PREFIX_PATH=<Qt 6>/lib/cmake
cmake --build build/debug --target notation_tests
ctest --test-dir build/debug -R notation_tests --output-on-failure
cmake -P muse/tools/agents/check.cmake              # format and rules for the changed files
```

Build and run only the tests of the modules you touched: `ctest -N` lists them,
each is a target of the same name. A change in `src/engraving` layout or drawing
also needs a visual test score in `vtest/scores` ([vtest/README.md](vtest/README.md));
never update `vtest/reference` just to make the check pass.

## Where code goes

- Framework code is changed in its own repository, `musescore/muse_framework`,
  not through `muse/` here. A change that updates `muse/` also fixes this app and
  its test mocks, and builds the tests.
- Pick the lowest layer that owns the concern: `engraving` knows nothing about the
  UI, `notation` wraps it for editing, `notationscene` and the QML modules show it.
- Decisions and coding rules are in the `dev-docs/` submodule: `CodeGuidelines.md`,
  `adr/` (commands: 00101-00116, engraving layout and file format: `adr/mss/`).
  Read the ADR for the area you change.

## What reviewers ask for most

- Look for an existing helper first: `staff2track()` and `track2staff()` instead of
  `* VOICES`, `toNote()` and friends instead of casts, the utils of the module.
- Score files: write enums by name through `TConv`, never as int. A changed default
  or property also needs the read path for older files (`src/engraving/rw`, `compat`).
- Tests: `ASSERT_*` for a pointer you then use, right after you get it; `EXPECT_*`
  for the rest. Delete test files nothing loads.
- Check iterators and pointers from lookups before use; log an error you swallow.
- `reserve()` a vector of known size; no copies in range-for.
- Names say what the function does, with the unit where there is one.
- Every changed line serves the purpose of the pull request.

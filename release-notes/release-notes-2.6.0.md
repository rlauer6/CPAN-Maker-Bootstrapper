# CPAN::Maker::Bootstrapper 2.6.0 Release Notes

## Overview

This release introduces the `import-dist` command and its backing
role, `CPAN::Maker::Bootstrapper::Role::DistImporter`, along with
three new test files that exercise distribution import behavior.
Supporting build-system improvements include optional `cpm`
experimental-config support, a `$(PERLINCLUDE)` variable in the
`test-author` target, and a new dependency on `CPAN::Meta`.

---

## New Command: `import-dist`

A new command, `import-dist`, is registered in
`cpan-maker-bootstrapper.yml` and implemented by the new role
`CPAN::Maker::Bootstrapper::Role::DistImporter`. This command
provides a mechanism for importing a CPAN distribution directly,
complementing the existing `import` (manifest-driven) and
`import-scaffold` (CLI::Simple tarball) commands.

The new role ships as `lib/CPAN/Maker/Bootstrapper/Role/DistImporter.pm.in`.

---

## New Tests

Three test files covering distribution import scenarios are added:

- `t/import-dist-comparison.t`
- `t/import-dist-dependencies.t`
- `t/import-dist-inspection.t`

These tests exercise the `DistImporter` role's comparison,
dependency discovery, and file-inspection behavior respectively.

---

## Behavioral Changes

### `_import_project` Accepts a `post_build` Hook

`CPAN::Maker::Bootstrapper::Role::Installer::_import_project` now
accepts an optional `post_build` named argument. When supplied, it
is invoked as a coderef with the temporary build directory as its
argument after a successful build. Failures during the post-build
callback are logged as warnings rather than propagating as
exceptions, so a failed inspection step does not abort an otherwise
successful import.

### `find_deps` Enables Recommended/Required Scanning

`CPAN::Maker::Bootstrapper::Role::CreateDeps::find_deps` now passes
`recommend_require => $TRUE` when constructing
`Module::ScanDeps::Static` instances. This causes the scanner to
include modules that are conditionally required as recommended
dependencies rather than ignoring them, producing a more complete
inter-module dependency graph.

### `_manifest_file_listing` Debug Logging

`CPAN::Maker::Bootstrapper::Role::Importer::_manifest_file_listing`
now emits a `warn` at debug level reporting the resolved path of
`Importer.pm` as found in `%INC`. This aids diagnostics when
troubleshooting manifest-driven imports in complex library
environments.

---

## Build System Changes

### Optional `cpm` Experimental Configuration

`.includes/local.mk` gains `CPM_CONFIG` (defaulting to
`cpm-config.yaml`) and `CPM_CONFIG_ARGS`. When a file named by
`CPM_CONFIG` exists in the project root, `--experimental-config
$(CPM_CONFIG)` is automatically appended to `cpm install`
invocations. This allows projects to use `cpm`'s experimental
configuration file without modifying managed build files.

A commented-out `distribution_custom` example block is also added to
`local.mk` as documentation.

### `test-author` Uses `$(PERLINCLUDE)`

`.includes/test.mk` replaces the hardcoded `-I lib -I
local/lib/perl5` in the `test-author` recipe with `$(PERLINCLUDE)`.
This makes the author test include path consistent with the rest of
the build system and respects any project-level override of
`PERLINCLUDE`. The `mkdir -p xt/author` call previously in that
recipe is also removed.

### `git.mk` Additions

`.includes/git.mk` adds `suggests` and `recommends` to
`RECOMMENDED_ARTIFACTS` so those files are staged during `make git`.
The `test-requires` entry appears twice in the list; the ChangeLog
notes this is harmless. The `find` command used during repository
initialization now prunes the `local/` directory in addition to
`.git`, preventing locally installed dependencies from being
accidentally staged.

---

## Dependency Changes

`CPAN::Meta` 2.150010 is added as a new runtime requirement in both
`requires` and `cpanfile`.

---

## Internal / Infrastructure

`deps.mk` gains a large block of intra-project dependency entries
for a `tmp/Bedrock` tree. These entries are scanner output produced
during a development import of the Bedrock project and are not part
of the `CPAN::Maker::Bootstrapper` distribution itself; they reflect
incidental use of the tool against an external codebase at the time
of the release scan.

---

## ChangeLog Notes and Observations

- **`deps.mk` Bedrock entries**: The ChangeLog entry is accurate
  ("add tmp/Bedrock intra-project dependency entries (scanner output
  from imported Bedrock tree)"), but the presence of several hundred
  lines of unrelated `./tmp/Bedrock/...` targets in the committed
  `deps.mk` is surprising. These entries reference a tree that is not
  part of this distribution. Projects that use the bootstrapper and
  run `cmb create-deps` will generate their own `deps.mk`; this entry
  appears to be a development artifact that was inadvertently
  committed. It has no effect on consumers of the distribution but
  adds significant noise to the release artifact.

- **`DistImporter.pm.in` not in the Changed Files Listing**: The
  git status shows `A lib/CPAN/Maker/Bootstrapper/Role/DistImporter.pm.in`
  (added), and the ChangeLog correctly lists it as new. However, the
  Changed Files Listing artifact (`<document index="2">`) does not include it.
  This is consistent with the listing representing files modified or
  present in the prior release, not newly added files; it is not an
  error in the release itself.

- **Test files not in the Changed Files Listing**: Similarly,
  `t/import-dist-comparison.t`, `t/import-dist-dependencies.t`, and
  `t/import-dist-inspection.t` are marked added in git status but
  absent from the Changed Files Listing, consistent with the same
  explanation above.

- **`test-requires` listed twice in `RECOMMENDED_ARTIFACTS`**: The
  ChangeLog notes this is harmless. No action is required, but a
  cleanup patch would be reasonable.

---

## Commit Message

Add `import-dist` command and `DistImporter` role with post-build
hook support, `cpm` experimental-config integration, and `CPAN::Meta`
dependency.
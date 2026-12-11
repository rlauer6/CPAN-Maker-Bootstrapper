# CPAN::Maker::Bootstrapper 2.6.2 Release Notes

## Overview

This patch release makes modulino support configurable, allowing projects
that do not need a command-line wrapper to disable the associated build
machinery.

---

## Configurable Modulino Support

The managed Makefile introduces `MODULINO_ENABLED`, which defaults to `1`.
The modulino and bash-completion rules in `.includes/bash-completion.mk`
are enabled only when this variable is set to `1`.

For a library-only distribution that does not need these rules, add the
following to `config.mk`:

```makefile
MODULINO_ENABLED = 0
```

This prevents the bash-completion machinery from generating a modulino
wrapper for the project. It does not remove existing wrapper files.

---

## Changes Requiring User Action

None. Existing projects retain the previous behavior by default. Projects
that do not need modulino support can opt out explicitly.

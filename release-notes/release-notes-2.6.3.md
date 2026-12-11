# CPAN::Maker::Bootstrapper 2.6.3 Release Notes

## Overview

This patch release adds PAUSE publishing extension registration files
and corrects a build regression affecting the handling of rendered
source files.

---

## PAUSE Publishing Extension

The ChangeLog records the addition of `role.mk` and `role.yml` for the
PAUSE upload extension beneath `.roles/`. These files integrate the
extension with the project's Makefile and command framework.

This follows the extension architecture introduced in 2.5.1, which
moved publishing functionality out of the core bootstrapper. CPAN
publishing remains an opt-in capability rather than a requirement for
building and testing a distribution.

---

## Build System Fix

A reference to `RENDERED_MODULES` in the Makefile has been corrected to
`RENDERED_SOURCE_FILES`. The incorrect variable could prevent a build
from completing when some dependencies were missing.

---

## Changes Requiring User Action

No mandatory project configuration changes are identified in this
release. Existing bootstrapped projects should refresh their managed
build files to obtain the Makefile correction. PAUSE publishing remains
optional.

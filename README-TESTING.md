# Testing with CPAN::Maker::Bootstrapper

## Introduction

CPAN::Maker::Bootstrapper (CMB) provides a framework for developing,
testing, and packaging Perl distributions. An integral part of that
framework is the automatic discovery, classification, and installation
of Perl module dependencies, including those required to test the
software.

CMB distinguishes between two primary categories of tests:

- **Distribution tests** — tests that accompany the distribution and
  establish that the software functions as expected in the consumer's
  environment.
- **Author tests** — tests intended for developers of the software
  that may require additional Perl modules, external services,
  specialized configurations, or other environmental prerequisites.

This distinction is important not only in determining when and by whom
tests are executed, but also in determining which dependencies become
requirements of the distribution. Dependencies needed exclusively by
author tests should not impose additional installation requirements on
consumers of the software.

While CMB automates much of the dependency management and test
execution process, it does not attempt to define a project's testing
methodology or release criteria. Authors are free to organize their
tests, establish the conditions under which they execute, and define
additional testing workflows through the project's `project.mk` file.

CMB provides conventional testing targets for common development
activities as well as extension points for more specialized testing
requirements.

This document describes those conventions, explains how testing fits
into CMB's dependency management model, and provides practical
examples of how authors can extend the framework to accommodate their
own testing requirements.

# Table of Contents

* [Testing with CPAN::Maker::Bootstrapper](#testing-with-cpanmakerbootstrapper)
  * [Introduction](#introduction)
  * [Testing Targets](#testing-targets)
    * [A Note on `test-local`](#a-note-on-test-local)
  * [Dependency Management](#dependency-management)
    * [Dependency Classification](#dependency-classification)
    * [The Local Development Environment](#the-local-development-environment)
    * [Testing Optional Functionality](#testing-optional-functionality)
    * [Development Dependencies and Distribution Requirements](#development-dependencies-and-distribution-requirements)
  * [Distribution Tests](#distribution-tests)
    * [Writing Distribution Tests](#writing-distribution-tests)
    * [Running Distribution Tests](#running-distribution-tests)
    * [Distribution Test Dependencies](#distribution-test-dependencies)
    * [The Bootstrap Test](#the-bootstrap-test)
    * [Testing During Development and Installation](#testing-during-development-and-installation)
  * [Author Tests](#author-tests)
    * [Preparing the Author Testing Environment](#preparing-the-author-testing-environment)
    * [Running Author Tests](#running-author-tests)
    * [Testing Optional Features](#testing-optional-features)
  * [Organizing and Selecting Author Tests](#organizing-and-selecting-author-tests)
    * [Selecting Author Tests](#selecting-author-tests)
    * [Recursive Test Discovery](#recursive-test-discovery)
    * [Installing Dependencies for All Author Tests](#installing-dependencies-for-all-author-tests)
    * [Organizing Tests by Environmental Requirements](#organizing-tests-by-environmental-requirements)
  * [Project-Specific Testing Targets](#project-specific-testing-targets)
    * [A Practical Example: Bedrock](#a-practical-example-bedrock)
    * [Defining Collections of Tests](#defining-collections-of-tests)
    * [Delegating Test Execution](#delegating-test-execution)
    * [Validating Environmental Requirements](#validating-environmental-requirements)
    * [Establishing the Testing Environment](#establishing-the-testing-environment)
    * [Preparing Dependencies](#preparing-dependencies)
    * [Extending the Framework](#extending-the-framework)
  * [Release Testing](#release-testing)
  * [Smoke Testing](#smoke-testing)
    * [Ad Hoc Testing](#ad-hoc-testing)
    * [Defining a Smoke Test Suite](#defining-a-smoke-test-suite)
    * [Extending Smoke Testing](#extending-smoke-testing)
  * [Testing the Distribution](#testing-the-distribution)
    * [Clean-Room Testing](#clean-room-testing)
    * [Build Requirements](#build-requirements)
    * [Continuous Integration](#continuous-integration)
    * [Distribution Validation and Release Qualification](#distribution-validation-and-release-qualification)
    * [Validation Prior to Publishing](#validation-prior-to-publishing)
  * [Tips and Tricks](#tips-and-tricks)
    * [Exercising Optional Functionality in Distribution Tests](#exercising-optional-functionality-in-distribution-tests)
    * [Reconstructing the Local Development Environment](#reconstructing-the-local-development-environment)
  * [A Typical Development and Testing Workflow](#a-typical-development-and-testing-workflow)
    * [Day-to-Day Development](#day-to-day-development)
    * [Exercising Optional Functionality](#exercising-optional-functionality)
    * [Exercising Specialized Functionality](#exercising-specialized-functionality)
    * [Preparing a Release](#preparing-a-release)
    * [Summary](#summary)

## Testing Targets

CMB provides a number of Makefile targets for preparing the testing
environment and executing tests. These targets are available to
projects without requiring additional configuration.

| Target | Description |
|---|---|
| `test` | Build the software as necessary, resolve distribution test dependencies, and execute distribution tests. |
| `test-local` | Extension point for project-specific development testing activities. |
| `author-local` | Discover and install Perl module dependencies required by the selected author tests. |
| `test-author` | Execute the selected author tests. |
| `test-release` | Extension point for project-specific release qualification. |
| `test-smoke` | Execute an explicitly selected collection of tests without initiating build activities or dependency resolution. |


Unlike distribution tests, author tests are executed independently of
the build process. Authors are responsible for preparing the
environment in which these tests execute, including installing any
additional Perl module dependencies using the `author-local` target.

The `test-local` and `test-release` targets provide extension points
through which authors can incorporate project-specific requirements
into their testing workflows. CMB does not provide a default
implementation of these targets.

Authors may also define additional testing targets in `project.mk`,
taking advantage of the testing facilities provided by CMB without
duplicating their implementation.

The available testing targets, including those defined by the project,
can be displayed using:

```shell
make help
```

### A Note on `test-local`

The `test-local` target provides an extension point for preparing the
local development environment prior to executing distribution
tests. Authors should exercise caution when extending this target.

Distribution tests should be self-contained and should not depend on
preparatory activities performed by CMB. Consumers of the distribution
will typically execute these tests through standard Perl installation
tools without access to the project's CMB development environment.

Any preparation required by a distribution test, such as creating
temporary files or initializing test fixtures, should generally be
performed by the test itself.

If a test requires a specially prepared environment, external
services, or resources that cannot reasonably be expected to exist in
the consumer's environment, consider making it an author test instead.

A successful execution of `make test` should not depend on
environmental preparation that would be absent when the distribution
is installed by a consumer.

Another use of `test-local` is to extend the testing performed during
development to accommodate alternative testing mechanisms.

For example, the Bedrock project uses YAML files to describe tests of
its templating language and provides its own mechanism for executing
these tests. By extending `test-local` in `project.mk`, Bedrock
incorporates these additional tests into its normal development
testing workflow.

Such extensions are appropriate provided that the distribution tests
themselves remain independent of the activities performed by
`test-local`.

[Back to Table of Contents](#table-of-contents)

## Dependency Management

One of the primary objectives of CMB is to relieve authors of much of
the responsibility for manually maintaining Perl module dependency
specifications. As the software evolves, CMB discovers dependencies by
examining Perl source files and tests, generating the dependency
specifications used during development and when constructing the
distribution.

### Dependency Classification

CMB distinguishes between three principal categories of Perl module
dependencies:

- **Runtime dependencies** — modules required by the software itself.
- **Distribution test dependencies** — modules required to execute the
  tests that accompany the distribution.
- **Author test dependencies** — modules required to execute tests
  intended exclusively for the author.

CMB further classifies distribution dependencies according to their
relationship to the software:

- `requires` — modules necessary for the software to function or for
  its distribution tests to execute.
- `recommends` — modules whose installation is recommended but not
  required.
- `suggests` — modules that may provide additional or optional
  functionality.

In determining the dependencies of a project, CMB accounts for modules
provided by the project itself and modules included in the Perl core,
taking into consideration the minimum supported version of
Perl. Authors can also supplement and filter the dependencies
discovered by CMB.

### The Local Development Environment

CMB maintains a local Perl module installation in the project's
`local/` directory. Using the configured dependency installer, CMB
installs the modules required during development without requiring the
author to install those modules into the system Perl environment.

Only distribution dependencies classified as `requires` are
automatically installed into the local development
environment. Dependencies classified as `suggests` or `recommends` are
not automatically installed by CMB.

As source files and distribution tests are added or modified, CMB can
discover new dependencies and install them as part of the normal
development workflow.

Author test dependencies are managed separately, and their
installation is an explicit operation performed by the
author. Although their dependency specifications are maintained
separately, runtime, distribution test, and author test dependencies
are installed into the same local development environment.

### Testing Optional Functionality

The separation of distribution and author test dependencies provides a
convenient mechanism for testing optional functionality without making
that functionality a requirement of the distribution.

Consider a distribution that optionally supports Argon2 password
hashing through the `Crypt::Argon2` module. The author may classify
this module as a suggested or recommended dependency rather than
requiring all consumers to install it.

To exercise this functionality, an author test can simply include:

```perl
use Crypt::Argon2;
```

Executing:

```shell
make author-local
```

installs the module into the local development environment, allowing
the author to exercise the optional functionality without promoting
the module to a required distribution dependency.

A module that is optional for the consumer can therefore be a
requirement for the author when testing that particular functionality.

### Development Dependencies and Distribution Requirements

It is important to recognize that the modules installed in the local
development environment do not necessarily represent the requirements
of the distribution.

The local environment may accumulate modules over the course of
development, including modules required by author tests, dependencies
of modules that are no longer used, and modules installed for other
development activities.

Consequently, the successful execution of tests within the local
development environment does not necessarily establish that the
distribution declares all of its dependencies correctly.

Testing the assembled distribution in an environment independent of
the development environment is therefore an important part of
validating a distribution prior to release. CMB provides facilities
for performing such validation, which are discussed later in this
document.

[Back to Table of Contents](#table-of-contents)

## Distribution Tests

Distribution tests reside in the project's `t/` directory and
accompany the software when the distribution is published. These tests
are executed by the author during development and distribution
construction, and by consumers when installing the distribution using
standard Perl installation tools.

Distribution tests need not be limited to unit tests. They may include
functional tests, integration tests, or any other tests that can
reasonably be executed in the consumer's environment.

### Writing Distribution Tests

When writing distribution tests, authors should avoid making
assumptions about the environment in which the tests will execute. In
particular, tests should not depend on:

- The author's development directory structure.
- Modules that are not declared as distribution dependencies.
- Particular database servers or other external services.
- Project-specific configuration files or credentials.
- Preparatory activities performed by the CMB development framework.

Tests should be responsible for creating and cleaning up any temporary
files, directories, or other resources they require.

If testing a particular feature requires a specially prepared
environment or the installation of optional dependencies, consider
making it an author test instead.

### Running Distribution Tests

Testing is an integral part of the CMB build process. Under normal
circumstances, executing:

```shell
make
```

performs the activities necessary to construct the distribution,
including dependency resolution and execution of the distribution
tests as part of distribution construction.

Authors do not need to explicitly invoke a testing target before
building the distribution.

During development, however, an author may wish to execute the
distribution tests without constructing a new distribution. This can
be accomplished using:

```shell
make test
```

This target ensures that the source files and local Perl module
dependencies are available and executes the tests directly from the
development tree.

The distinction is that `make test` tests the software in the
development tree, whereas constructing the distribution tests the
software as it has been assembled for distribution.

Authors may suppress the execution of tests during distribution
construction by setting `SKIP_TESTS` to a non-empty value:

```shell
make SKIP_TESTS=1
```

This can be useful during development when the author wishes to
construct a distribution without incurring the cost of executing its
tests. However, a distribution constructed in this manner should not
be considered a tested distribution.

### Distribution Test Dependencies

As tests are added or modified, CMB examines them for Perl module
dependencies. For example, adding the following statement to a
distribution test:

```perl
use Test::Deep;
```

allows CMB to discover `Test::Deep` as a test dependency, install it
into the local development environment as necessary, and incorporate
it into the dependency specification of the distribution.

Authors should therefore be mindful that introducing a dependency into
a distribution test may introduce an additional installation
requirement for consumers of the software.

### The Bootstrap Test

CMB provides a generated bootstrap test that performs basic validation
that the project's principal Perl module can be loaded. For example,
the generated test for CMB itself is
`t/00-cpan-maker-bootstrapper.t`.

Although useful for detecting fundamental problems with the software
and its dependencies, this generated test is not a substitute for
tests that establish the correctness of the software's behavior.

Authors should create additional test files rather than modify the
generated bootstrap test directly.

### Testing During Development and Installation

As discussed in [Dependency Management](#dependency-management), CMB
uses `local/` to provide a controlled development environment. Testing
the assembled distribution in an independently prepared environment
provides additional assurance; see
[Testing the Distribution](#testing-the-distribution).

Distribution tests should be written with the assembled distribution
and its declared dependencies in mind, rather than the conveniences
afforded by the development environment.

A distribution test should not require CMB to execute successfully.

[Back to Table of Contents](#table-of-contents)

## Author Tests

Author tests are intended for developers of the software and reside in
the project's `xt/author/` directory. Unlike distribution tests,
author tests are not expected to execute as part of the consumer's
installation process.

Author tests are particularly useful for testing:

- Optional features of the software.
- Integration with database servers and other external services.
- Functionality requiring specialized configuration or credentials.
- Compatibility with particular implementations or versions of
  external software.
- Functionality that cannot reasonably be exercised in an arbitrary
  consumer environment.

The distinction between distribution tests and author tests is not
necessarily one of complexity, but rather one of environmental
requirements and intended audience.

### Preparing the Author Testing Environment

The author is responsible for establishing the environment in which
author tests execute. This may involve starting containers,
configuring external services, establishing environment variables, or
installing additional software.

CMB assists with this preparation by discovering and installing the
Perl module dependencies required by author tests.

To install these dependencies, execute:

```shell
make author-local
```

Unlike the dependency resolution that occurs during the normal build
process, installation of author test dependencies is an explicit
operation. Authors should invoke this target when initially preparing
their testing environment or when introducing additional Perl module
dependencies into their author tests.

The `author-local` target does not attempt to satisfy environmental
requirements other than Perl module dependencies.

### Running Author Tests

Author tests can be executed using:

```shell
make test-author
```

By default, CMB executes the test files located directly within
`xt/author/`. If `AUTHOR_TESTS` is empty, neither `test-author` nor
`author-local` performs its default operation.

The `test-author` target does not build the software, regenerate
source files, or install dependencies. It executes the selected tests
against the existing development environment. In particular, changes
to `.pm.in` files are not reflected in the generated `.pm` files until
the appropriate build targets have been executed. Use `make check`
to regenerate source files and perform syntax checks when necessary.

This separation is intentional. An author may wish to execute the same
tests repeatedly while making changes to the environment rather than
to the software itself. For example, an author might execute a
collection of database integration tests against several versions of a
database server without modifying the Perl source code.

Authors are responsible for ensuring that the software and its testing
environment are in the desired state before executing author tests.

### Testing Optional Features

As discussed in the Dependency Management section, author tests
provide a mechanism for exercising optional functionality without
imposing additional installation requirements on consumers of the
distribution.

When writing tests specifically intended to exercise an optional
feature, authors should consider whether the absence of a dependency
should result in a skipped test or a failed test.

For example, an author test intended to exercise Argon2 password
hashing might simply declare:

```perl
use Crypt::Argon2;
```

rather than conditionally skipping the test when the module is
unavailable.

Since CMB can discover and install this dependency through the
`author-local` target, its absence may indicate that the author has
not adequately prepared the testing environment.

Although there are legitimate reasons to conditionally skip author
tests, authors should avoid situations in which a successful test run
gives the impression that functionality has been tested when it has
not.

Where different tests require different execution environments,
organizing those tests into separately executable collections may be
preferable to introducing conditional logic into the tests
themselves. The following sections describe how CMB accommodates such
testing workflows.

[Back to Table of Contents](#table-of-contents)

## Organizing and Selecting Author Tests

By default, CMB discovers author tests located directly within the
`xt/author/` directory. Test files located in subdirectories are not
automatically included.

This convention allows authors to organize tests into collections that
have different environmental requirements without having to introduce
conditional logic into the tests themselves.

Consider a project that supports several database engines. Its author
tests might be organized as follows:

```text
xt/author/
    00-config.t
    01-serialization.t
    database/
        mysql/
        postgresql/
        oracle/
        sqlite/
```

The tests located directly within `xt/author/` can be executed in a
common development environment, while the tests in the
database-specific subdirectories may require different services,
credentials, configuration, or additional software.

Under this arrangement, executing:

```shell
make test-author
```

does not attempt to execute the database-specific tests.

### Selecting Author Tests

The `AUTHOR_TESTS` Makefile variable defines the collection of author
tests upon which CMB operates. Authors can override this variable in
`project.mk` or on the command line.

For example, to execute a single author test:

```shell
make test-author AUTHOR_TESTS=xt/author/00-config.t
```

To execute a collection of tests located in a subdirectory:

```shell
make test-author AUTHOR_TESTS="$(find xt/author/database/mysql -name '*.t' -type f | paste -sd ' ' -)"
```

The same variable controls the discovery of author test
dependencies. To discover and install the Perl module dependencies
required by the MySQL tests:

```shell
make author-local AUTHOR_TESTS="$(find xt/author/database/mysql -name '*.t' -type f | paste -sd ' ' -)"
```

The meaning of `AUTHOR_TESTS` is therefore consistent across both
targets: it identifies the collection of tests upon which the
requested operation is performed.

### Recursive Test Discovery

Authors may also use subdirectories simply as a means of organizing a
large collection of tests that can all execute within the same
environment.

In such cases, recursive discovery can be enabled by defining
`AUTHOR_TESTS` in `project.mk`:

```makefile
AUTHOR_TESTS := $(shell find xt/author -type f -name '*.t' -print)
```

Both `author-local` and `test-author` will then operate on all author
tests, regardless of their location within the directory hierarchy.

### Installing Dependencies for All Author Tests

For projects with separately executable collections of author tests,
it may be convenient to install the Perl module dependencies for all
author tests at once while retaining selective test execution.

This can be accomplished without modifying `project.mk`:

```shell
make author-local AUTHOR_TESTS="$(find xt/author -type f -name '*.t' -print | paste -sd ' ' -)"
```

Installing the dependencies for all author tests does not obligate the
author to execute all of those tests within the same environment.

Since the dependencies are installed into the common local development
environment, authors can subsequently execute individual collections
of tests as their respective environmental requirements are satisfied.

### Organizing Tests by Environmental Requirements

Authors should consider organizing tests according to the conditions
under which they execute, rather than solely according to the
components of the software they exercise.

For projects with specialized testing requirements, repeatedly
specifying collections of tests and their associated configuration on
the command line can become cumbersome.

CMB's testing targets can be used as building blocks for
project-specific testing workflows. By defining additional targets in
`project.mk`, authors can encapsulate test selection, environmental
validation, and configuration while delegating test execution to CMB.

The following section demonstrates this approach using examples from
the Bedrock project.

[Back to Table of Contents](#table-of-contents)

## Project-Specific Testing Targets

CMB's testing targets are intended to be useful both as standalone
developer utilities and as building blocks for more specialized
testing workflows.

Authors can define additional targets in `project.mk` that select
tests, establish the conditions under which they execute, and delegate
test execution to CMB.

This approach avoids duplicating the test execution mechanisms
provided by CMB while allowing authors to accommodate the particular
requirements of their software.

### A Practical Example: Bedrock

Bedrock is an example of a project whose author tests have a variety
of environmental requirements. Among other things, Bedrock supports
several database engines, including MySQL, PostgreSQL, Oracle, and
SQLite.

Rather than attempting to execute all database tests in a single
environment or introducing conditional logic into individual tests to
accommodate different environments, Bedrock organizes these tests into
separate collections and provides Makefile targets for executing each
collection.

### Defining Collections of Tests

Collections of tests can be defined using ordinary Makefile
variables. For example:

```makefile
SQLITE_TESTS := $(shell find xt/author/database/sqlite -name '*.t' -type f)
ORACLE_TESTS := $(shell find xt/author/database/oracle -name '*.t' -type f)
```

These variables identify the tests associated with each database
engine and can be used when invoking CMB's author testing targets.

### Delegating Test Execution

The SQLite tests provide a particularly simple example of a
project-specific testing target:

```makefile
.PHONY: test-sqlite
test-sqlite: ## tests for the SQLite engine driver
	$(NO_ECHO)$(MAKE) test-author AUTHOR_TESTS="$(SQLITE_TESTS)"
```

The author can now execute the SQLite tests using:

```shell
make test-sqlite
```

The project-specific target is responsible only for selecting the
tests. CMB remains responsible for establishing the Perl include paths
and invoking the test harness.

Note the use of `$(MAKE)` rather than invoking `make` directly, and
the quoting of the value assigned to `AUTHOR_TESTS`.

### Validating Environmental Requirements

Some collections of author tests require external services. Bedrock
uses Docker containers to provide several of the database servers
against which its database engine drivers are tested.

Before executing tests that require a database server, it is useful to
establish that the corresponding container is running.

Since Bedrock follows a naming convention for both its containers and
the scripts used to start them, this validation can be implemented as
a reusable Makefile function:

```makefile
define check-container
if [ -z "$$(docker ps --filter 'name=^/bedrock-$(1)$$' -q)" ]; then \
  echo >&2 "$(1) container is not running...use $(1)-up"; \
  exit 1; \
fi
endef
```

This function provides a useful diagnostic when the author has
neglected to prepare the testing environment. It does not attempt to
establish that the database server is fully operational or correctly
configured. That remains the responsibility of the tests themselves.

### Establishing the Testing Environment

In addition to requiring a running database server, the Oracle tests
require database credentials and connection information.

The project-specific target can establish these requirements before
delegating execution to CMB:

```makefile
.PHONY: test-oracle
test-oracle: ## tests for the Oracle engine driver
	$(NO_ECHO)$(call check-container,oracle); \
	DBI_USER=dev_user \
	DBI_PASS=DevPassword123 \
	DBI_DSN='dbi:Oracle://127.0.0.1:1521/FREEPDB1' \
	$(MAKE) test-author AUTHOR_TESTS="$(ORACLE_TESTS)"
```

The author can now execute the Oracle tests using:

```shell
make test-oracle
```

The credentials in this example are intended for a local development
database. Authors should avoid embedding production credentials or
other sensitive configuration information in project Makefiles.

Notice that the target does not attempt to start the container, build
the software, or install additional Perl modules. The author remains
responsible for preparing the environment.

The target simply validates an environmental prerequisite, establishes
the configuration required by the tests, and delegates execution to
CMB.

### Preparing Dependencies

The Perl module dependencies required by a particular collection of
tests can be installed using `author-local` and the same test
selection mechanism used by `test-author`.

Alternatively, the author can
[install dependencies for all author tests](#installing-dependencies-for-all-author-tests)
at once and execute individual collections as their respective
environmental requirements are satisfied.

### Extending the Framework

The Bedrock examples illustrate an important aspect of CMB's design:
specialized testing workflows do not necessarily require additional
features in the framework itself.

By combining ordinary Makefile facilities with CMB's testing targets,
authors can accommodate a wide variety of testing requirements while
maintaining a consistent interface for executing tests.

The project is responsible for selecting tests and establishing their
execution environment. CMB provides the mechanisms for discovering
dependencies, installing Perl modules, and executing the selected
tests.

This separation allows CMB to remain independent of the particular
technologies, services, and testing methodologies employed by
individual projects.

[Back to Table of Contents](#table-of-contents)

## Release Testing

Release qualification is the process of establishing that the software
meets the criteria defined by the project for a new release.

Since these criteria vary considerably among projects, CMB does not
impose a release testing methodology. Instead, it provides the
`test-release` target as an extension point through which authors can
implement their own release qualification procedures.

Release qualification does not necessarily require additional
tests. It may simply involve executing existing collections of tests
under the appropriate conditions.

For example, a project that supports several database engines might
require successful execution of the tests for each supported engine
before publishing a new release.

Using the Bedrock examples from the preceding section, a release
qualification procedure might be implemented in `project.mk` as
follows:

```makefile
test-release::
	$(NO_ECHO)$(MAKE) test
	$(NO_ECHO)$(MAKE) test-author
	$(NO_ECHO)$(MAKE) test-database
	$(NO_ECHO)$(MAKE) test-mysql
	$(NO_ECHO)$(MAKE) test-postgresql
	$(NO_ECHO)$(MAKE) test-oracle
	$(NO_ECHO)$(MAKE) test-sqlite
```

The author can then execute:

```shell
make test-release
```

The use of a double-colon rule allows the author to extend the target
provided by CMB.

Note that CMB does not automatically invoke `test-release` during
distribution construction. The author determines when release
qualification is appropriate and is responsible for satisfying the
environmental requirements of the tests being executed.

Release qualification should not be confused with validation of the
distribution itself. CMB performs activities during distribution
construction that are necessary to produce a valid Perl
distribution. Whether the software meets the project's criteria for
release is a separate consideration.

[Back to Table of Contents](#table-of-contents)

## Smoke Testing

Smoke tests typically provide a quick assessment of whether software
is sufficiently functional to warrant further testing. During
development, authors may also wish to execute individual tests or
small collections of tests without initiating the normal build
process.

CMB provides the `test-smoke` target for executing an explicitly
selected collection of tests within the existing local development
environment.

Unlike the distribution and author testing targets, `test-smoke` does
not impose any conventions regarding the location or classification of
tests. Authors specify the tests to be executed using the
`SMOKE_TESTS` Makefile variable.

### Ad Hoc Testing

To execute an individual distribution test:

```shell
make test-smoke SMOKE_TESTS=t/05-parser.t
```

Tests may be selected from both the distribution and author test
suites:

```shell
make test-smoke SMOKE_TESTS="t/05-parser.t xt/author/02-template.t"
```

The target can also be used to execute experimental tests that have
not yet been incorporated into the project's test suite:

```shell
make test-smoke SMOKE_TESTS=/tmp/experimental.t
```

The `test-smoke` target does not build the software, discover or
install dependencies, or otherwise prepare the testing
environment. CMB establishes the Perl include paths and invokes the
test harness using the selected tests.

As with `test-author`, changes to source templates such as `.pm.in`
files must be reflected in the generated source files before testing.
The author is responsible for ensuring that the software and its
dependencies are in the desired state.

### Defining a Smoke Test Suite

Projects may define a collection of tests that provides a quick
assessment of the software's functionality by assigning a value to
`SMOKE_TESTS` in `project.mk`:

```makefile
SMOKE_TESTS := t/00-my-project.t t/01-basic.t
```

The author can then execute this collection using:

```shell
make test-smoke
```

The predefined collection can still be overridden on the command line
when performing ad hoc testing.

If no tests have been selected, the target performs no testing.

### Extending Smoke Testing

Since `test-smoke` is implemented as a double-colon rule, authors may
also extend the target in `project.mk` to perform additional
project-specific smoke testing activities.

CMB does not prescribe what constitutes a smoke test or when smoke
tests should be executed. Authors may use this facility during
development, incorporate it into continuous integration workflows, or
use it as part of a project-specific release qualification procedure.

[Back to Table of Contents](#table-of-contents)

## Testing the Distribution

CMB executes distribution tests as part of the normal distribution
construction process. This provides a level of validation beyond
executing tests directly from the development tree, since the tests
exercise the software as it has been assembled for distribution.

The local development environment, together with CMB's dependency
management facilities, is intended to minimize the possibility that a
project inadvertently relies on dependencies or resources available
only in the author's environment.

Authors may obtain additional assurance by building and testing the
project in an independently prepared environment.

### Clean-Room Testing

CMB provides a containerized build facility that allows authors to
reproduce the build process outside their normal development
environment.

To install the supporting build infrastructure, execute:

```shell
make workflow
```

This installs the `builder` script, a build requirements file, and a
GitHub Actions workflow.

Once this infrastructure is in place, the author can execute a
containerized build locally:

```shell
make build-ci
```

The `build-ci` target copies the current working tree into a
disposable Docker container and invokes the `builder` script. The
builder prepares the build environment, installs the necessary build
dependencies, and invokes the project's normal build process.

The containerized build uses the current working tree, including
uncommitted changes, but reconstructs the local Perl module
installation independently of the author's existing development
environment.

Authors can therefore validate changes without first committing them,
pushing them to a remote repository, or disturbing their local
development environment.

The container build does not modify the original source tree.

### Build Requirements

The ability to construct a distribution in an independently prepared
environment may depend on more than the Perl module dependencies
discovered by CMB.

A project may require system libraries, development headers,
additional build utilities, or access to alternative CPAN
repositories.

The builder recognizes several project-specific files that allow
authors to describe these requirements:

| File | Purpose |
|---|---|
| `build-requires` | Additional Perl modules required to build the project. |
| `build-apt-deps` | Additional Debian packages required by the build. |
| `build-mirrors` | Additional CPAN-compatible repositories. |
| `builder.env` | Configuration of the build environment. |

Authors can also extend the build process through the `builder-pre`
and `builder-post` targets in `project.mk`.

Refer to the Continuous Integration section of the main CMB
documentation for additional information about configuring the
builder.

### Continuous Integration

The same builder infrastructure can be used by continuous integration
systems to construct and test the distribution following changes to
the project's repository.

An important aspect of CMB's design is that continuous integration
does not introduce a separate build procedure. The project's Makefile
remains the authoritative description of how the software is built.

Whether the build is executed directly by the author, within a local
Docker container, or by a continuous integration system, the same
project build rules are used.

Authors can incorporate additional testing procedures into their
continuous integration workflows as appropriate. As with author
testing during development, the environmental requirements of these
tests remain the responsibility of the project.

### Distribution Validation and Release Qualification

The ability to successfully construct and test a distribution in an
independent build environment establishes that the project can be
built under the conditions provided by that environment.

It does not necessarily establish that every optional feature has been
exercised, that the software is compatible with every supported
environment, or that the software satisfies the project's criteria for
release.

Distribution validation and project-specific release qualification are
complementary activities. Authors should employ both as appropriate
for their software.

### Validation Prior to Publishing

Authors who publish distributions to CPAN can extend CMB with the
PAUSE plugin:

```shell
make add-plugin PLUGIN=PAUSE
```

The plugin provides the `publish` target, which incorporates
distribution validation into the publishing process.

Publishing is not a prerequisite for building or testing a
distribution, nor does CMB assume that every distribution will be
published to CPAN. Projects may distribute their software privately or
employ other distribution mechanisms.

Refer to the PAUSE plugin documentation for details concerning its
validation and publishing procedures.

[Back to Table of Contents](#table-of-contents)

## Tips and Tricks

### Exercising Optional Functionality in Distribution Tests

Although author tests provide a convenient mechanism for testing
optional functionality, authors may choose to include such tests in
the distribution and conditionally execute them based on the
availability of optional dependencies.

For example, a distribution test might contain:

```perl
if (!eval { require Crypt::Argon2; 1 }) {
    plan skip_all => 'Crypt::Argon2 is not installed';
}
```

Since CMB does not automatically install dependencies classified as
`suggests` or `recommends`, the author may wish to explicitly install
the optional module into the local development environment. For
example, using `cpm`:

```shell
cpm install -L local Crypt::Argon2
```

The author can then execute the distribution tests using `make test`
or execute an individual test using `test-smoke`. This does not
change the dependency classification of `Crypt::Argon2` in the
distribution.

### Reconstructing the Local Development Environment

The local development environment may accumulate modules that are no
longer required or that were installed for author testing. To remove
these modules and reconstruct the local installation, execute:

```shell
rm -rf local
make local
```

This removes all modules installed in `local/`, including any modules
installed explicitly for author testing. Run `make author-local` and
reinstall any other optional modules as needed.

[Back to Table of Contents](#table-of-contents)

## A Typical Development and Testing Workflow

The testing facilities provided by CMB are intended to accommodate
different activities throughout the development lifecycle. Authors
need not employ every testing mechanism described in this document,
nor must they follow a prescribed sequence of testing activities.

The following examples illustrate how these facilities might be used
during the development and release of a Perl distribution.

### Day-to-Day Development

During normal development, the author constructs and tests the
distribution using:

```shell
make
```

CMB performs the necessary build activities, discovers and installs
dependencies as needed, constructs the distribution, and executes its
tests.

When the author wishes to execute the distribution tests without
constructing a new distribution:

```shell
make test
```

While investigating a particular issue or developing a new feature,
the author may wish to execute an individual test repeatedly without
initiating additional build activities:

```shell
make test-smoke SMOKE_TESTS=t/05-parser.t
```

### Exercising Optional Functionality

When developing or modifying optional features, the author can create
tests in `xt/author/` without introducing additional dependency
requirements for consumers of the distribution.

After preparing the testing environment and installing the necessary
Perl module dependencies:

```shell
make author-local
```

the author can execute the tests as often as necessary:

```shell
make test-author
```

Additional invocations of `author-local` are necessary when new Perl
module dependencies are introduced into the selected author tests and
are not already available in the local development environment.

### Exercising Specialized Functionality

Projects with more elaborate testing requirements may provide
additional targets in `project.mk`.

Using Bedrock as an example, an author working on the PostgreSQL
database engine driver might execute:

```shell
postgresql-up
make test-postgresql
```

The project-specific target validates the environmental prerequisites,
establishes the necessary configuration, and delegates execution of
the selected tests to CMB.

The author can concentrate on the component being developed without
executing unrelated tests or preparing environments that are not
relevant to the current development activity.

### Preparing a Release

Prior to releasing a new version of the software, the author may wish
to validate the distribution in an independently prepared build
environment:

```shell
make build-ci
```

Projects that define additional release qualification procedures can
execute those procedures using:

```shell
make test-release
```

For authors publishing to CPAN using the PAUSE plugin, the
distribution can subsequently be published using:

```shell
make publish
```

The particular combination of testing activities appropriate for a
release depends on the software and the release criteria established
by the project.

### Summary

CMB provides conventions and mechanisms for discovering dependencies,
preparing the local Perl development environment, executing tests, and
validating distributions.

By distinguishing between distribution and author tests, CMB allows
authors to exercise optional and specialized functionality without
imposing unnecessary dependency requirements on consumers of the
software.

By separating environment preparation from test execution and
providing extensible Makefile targets, CMB allows authors to construct
sophisticated testing workflows without duplicating functionality
provided by the framework.

Ultimately, the author determines what should be tested, under what
conditions those tests should execute, and what constitutes sufficient
testing for a release. CMB provides the mechanisms through which those
decisions can be implemented.

[Back to Table of Contents](#table-of-contents)

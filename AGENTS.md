# AGENTS.md

Objectos HTML: declare and generate HTML using pure Java.

JPMS module `objectos.html`, target JDK 25 (`JAVA_RELEASE := 25`).
The project is built by a hand-written `Makefile` — no Gradle/Maven.
`make` requires `JAVA_HOME` and fails fast otherwise.

## Build / test commands (reference)

- `make compile` → classes in `work/main`; `make test`; `make re-test` (force rerun).
- `make jar`, `make javadoc`, `make install`, `make publish`.

## Tests

- Runner is `objectos.html.RunTests` (`test/objectos/html/RunTests.java`). TestNG scans packages `objectos.*` and `objectox.*`; the only CLI argument is the output directory, so a single test/class **cannot** be selected from the command line. Every test method gets a 5 s timeout.
- `test/` mirrors `main/` package names.
- Tests for non-exported packages need `TEST_ADD_EXPORTS` / `TEST_ADD_READS` entries in the root `Makefile`. Add them when testing a new internal package.

## Layout & module boundaries

- `main/` — production sources (module `objectos.html`). `test/` — TestNG tests.
- Exported API (`main/module-info.java`): `objectos.html`, `objectos.html.format`, `objectos.html.markup`, `objectos.html.stream`.
- The whole `objectox.*` tree is **not exported** but still shipped in the jar.

## Objectos HTML

Public, exported API:

- `objectos.html`: main API. Most users only need this package.
- `objectos.html.format`: formatting Objectos HTML documents.
- `objectos.html.markup`: interfaces backing the declarative API.
- `objectos.html.stream`: interfaces backing the streaming API.

Implementation classes live in:

- `objectox.html`
- `objectox.html.attr`
- `objectox.html.elem`
- `objectox.html.format`
- `objectox.html.markup`
- `objectox.html.stream`

## TDD

This project is developed using TDD:

- Write tests first.
- Never write production code when there's no test code.
- The tests should drive the design of the class being developed.
- Don't limit yourself to the happy path; think hard on what ways can a functionality fail.
- Don't limit yourself to unit tests; include integration tests if you feel the need for them.
- Before modifying an existing production class, ensure that test coverage for the class is adequate.

## Code style

### Class declarations

When adding methods to a class, keep them sorted. First, by access level:

- public
- default (package-private) access
- protected
- private

Then sorted alphabetically.

In test classes, the `@DataProvider` annotated method should be placed immediately before the test method that uses it.
In other words, this placement takes precedence over the ordering above.

### Method invocations

Avoid having more than one method invocation in the same statement or sub-statement.

The following should be avoided:

```java
return append(s.subSequence(start, end));
```

The innermost method invocation should be declared as a local variable instead:

```java
final CharSequence sub;
sub = s.subSequence(start, end);

return append(sub);
```

Also, the use of method chaining should be minimized.

### Test assertions

Use `assertEquals` instead of `assertTrue` and `assertFalse`. In other words:

```java
// USE this form
assertEquals(active, true);
assertEquals(foo.cancelled(), false);

// DO NOT USE this form
assertTrue(active);
assertFalse(foo.cancelled());
```

### License header

Every Java source file starts with the Apache 2.0 header; the conventional copyright line is `Copyright (C) 2022-2026 Objectos Software LTDA.` New files must include it.

## Git commits

- Use the Git identity configured in the repository.
- Do not override `user.name` / `user.email` with `git -c` or environment variables.
- Do not rewrite existing commits to change their author without explicit permission.

## Notes

- Do not try to run the build.
- Do not try to run the tests.
- Just generate the code.

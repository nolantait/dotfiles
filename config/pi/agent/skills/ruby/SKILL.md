---
name: ruby
description: My preferences for how to program with Ruby
---

- Primitive initializer that takes exact arguments, complex factory methods
- `rspec` for tests, ensure a pragmatic test coverage, they should not be pedantic or tautological
- Prefer using the `dry-rb` family of gems when applicable
  - `dry-system` for building an app with a boot cycle
  - `dry-types` for type checking
  - `dry-struct` for typed data objects
  - `dry-schema` for parsing inputs
  - `dry-logger` for logging
  - `dry-inflector` for inflections
  - `dry-initializer` for initializing objects that have state
  - `dry-cli` for building CLIs
  - `dry-files` for stubbing file creation
  - `dry-monads` for operations/commands etc where we want something like Rust's `Result`
  - `dry-matcher` paired with dry monads for the result matcher
- Use preferred gems for higher level value objects
  - `percent` (`nolantait/percent` fork) for percentages
  - `money` for money

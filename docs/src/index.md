---
title: Overview
lead: A testing framework for Ring: suites, hooks, assertions, mocks, benchmarks and reports.
---

## Introduction

SimpleTests is a testing framework prototype for the Ring programming language. Write test functions, add them to a suite, and run the suite to get a colored report, or a JSON or TAP report for CI/CD.

## Features


- **25+ Assertions** — Equality, boolean, numeric, string, list, type, exception, custom
- **Test Suites** — Named suites with grouping support
- **Hooks** — `beforeAll`, `afterAll`, `beforeEach`, `afterEach` lifecycle hooks
- **Parameterized Tests** — Data-driven tests with automatic labeling
- **Tags & Filtering** — Tag tests and run only matching subsets
- **Skip & Expected Failure** — Mark tests as skipped or expected-to-fail (xfail)
- **Mock Objects** — Configurable return values, call tracking, and spying
- **Benchmarking** — Measure performance, compare approaches, ops/sec reporting
- **Rich Output** — Colored terminal output with pass/fail symbols
- **Multiple Formats** — Text (default), JSON, and TAP (Test Anything Protocol) reports

## Where to go next

- [Getting started](getting-started.html): install and the first suite.
- [Guide](guide.html): suite configuration, tags, parameterized tests, skipped tests, groups, mocks, benchmarks and output formats.
- [Samples](samples.html): the 2 programs of the package.
- [Assertion reference](api-assertions.html): every assertion.

## License

The project uses the MIT License.

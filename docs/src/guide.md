---
title: Guide
lead: Configure a suite, filter and group tests, use mocks and benchmarks, and choose the output format.
---

## Suite Configuration

```ring
suite = new TestSuite("My Suite")

# Hooks
suite.beforeAll("globalSetup")
suite.afterAll("globalTeardown")
suite.beforeEach("testSetup")
suite.afterEach("testTeardown")

# Settings
suite.setVerbose(true)
suite.setOutputFormat("text")   # "text", "json", or "tap"
suite.skipAllTests("Reason")    # Report every test as skipped
```


## Tags & Filtering

```ring
suite.addTestWithTags("API test", "testAPI", [:api, :network])
suite.setFilterTags([:api])   # Only run :api tests
suite.run()
```

## Parameterized Tests

```ring
# Statements
suite.addParameterizedTest("Multiply", "testMultiply", [
	[2, 3, 6], [0, 100, 0], [-1, 5, -5]
])
suite.run()

# Functions
func testMultiply aParams
	assert = new Assert
	assert.assertEqual(aParams[1] * aParams[2], aParams[3])
```

## Skipped & Expected Failures

```ring
suite.addSkippedTest("SSL Tests", "OpenSSL not installed")
suite.addExpectedFailure("Issue #99", "testBroken", "Known regression")
```

## Test Groups

```ring
aGroup = []
add(aGroup, [:name = "Insert", :func = "testInsert",
	:tags = [], :skip = false, :skipMsg = "",
	:xfail = false, :timeout = 0, :params = []])
suite.addGroup("Database Tests", aGroup)
```

## Mock Objects

```ring
mock = new Mock("PaymentGateway")
mock.setReturn(true)
mock.setReturn(false)

result1 = mock.invoke()             # returns true
result2 = mock.invokeWithArgs(["USD", 99.99])  # returns false

assert = new Assert
assert.assertTrue(mock.wasCalled())
assert.assertTrue(mock.wasCalledTimes(2))

? mock.cName                        # PaymentGateway
? mock.getCallCount()               # 2
aCall = mock.getCall(2)             # [:callNum = 2, :args = ["USD", 99.99], :timestamp = ...]
aLast = mock.getLastCall()          # Same as getCall(2) here
mock.resetMock()                    # Clears calls and call count (keeps return values)
```

## Benchmarking

```ring
bench = new Benchmark
bench.measure("Sort items", "testSort", 1000)
bench.compare("Approach A", "funcA", "Approach B", "funcB", 5000)
```


## Output Formats

**Text** (default): Colored terminal output with symbols and summary.

**JSON**: `suite.setOutputFormat("json")` — Structured test results.

**TAP**: `suite.setOutputFormat("tap")` — Test Anything Protocol for CI/CD.


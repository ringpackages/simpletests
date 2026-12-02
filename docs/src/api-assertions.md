---
title: Assertion reference
lead: The assertions of the Assert class, by kind.
---

## Equality

- `assertEqual(actual, expected)` — Values are equal
- `assertNotEqual(actual, notExpected)` — Values differ
- `assertStrictEqual(actual, expected)` — Equal value AND type

## Boolean

- `assertTrue(value)` — Value is truthy
- `assertFalse(value)` — Value is falsy

## Null & Type

- `assertNull(value)` — Value is NULL
- `assertNotNull(value)` — Value is not NULL
- `assertType(value, typeName)` — Type matches (e.g., "STRING")
- `assertIsString(value)`, `assertIsNumber(value)`, `assertIsList(value)`

## Numeric

- `assertGreaterThan(a, b)`, `assertGreaterOrEqual(a, b)`
- `assertLessThan(a, b)`, `assertLessOrEqual(a, b)`
- `assertBetween(val, min, max)` — min <= val <= max
- `assertApproxEqual(a, b, tolerance)` — |a - b| <= tolerance

## String

- `assertContains(str, substr)`, `assertNotContains(str, substr)`
- `assertStartsWith(str, prefix)`, `assertEndsWith(str, suffix)`
- `assertStringLength(str, n)`, `assertMatch(str, pattern)`
- `assertEmpty(value)`, `assertNotEmpty(value)`

## List

- `assertListEqual(a, b)` — Same elements in order
- `assertListContains(list, val)`, `assertListNotContains(list, val)`
- `assertListLength(list, n)`, `assertListSorted(list)`

## Exceptions

- `assertRaises(funcName)` — Function raises an exception
- `assertRaisesContaining(func, msg)` — Exception contains text
- `assertNoError(funcName)` — No exception thrown

## Custom

- `fail(message)` — Unconditional failure
- `assertWithMessage(condition, msg)` — Assert with custom message


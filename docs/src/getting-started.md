---
title: Getting started
lead: Install the package and write the first test suite.
---

## Install

Install the package with **RingPM**, the Ring package manager, in one step:

```bash
ringpm install simpletests from ringpackages
```

## Quick start

```ring
load "simpletests.ring"

new TestSuite("My Suite") {
	addTest("Math works", "testMath")
	run()
}

func testMath

	new Assert {
		assertEqual(2 + 2, 4)
		assertTrue(10 > 5)
		assertContains("Hello Ring", "Ring")
	}
```


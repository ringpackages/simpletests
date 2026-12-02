# The documentation of SimpleTests, made with ringdoc:
#
#     cd docs
#     ringdoc build
#     ringdoc pdf
#     ringdoc check

aDocProject = [
	:name = "SimpleTests",
	:tagline = "Testing framework for Ring",
	:logo = "T",
	:description = "A testing framework for the Ring programming language: test suites, hooks, 25+ assertions, parameterized tests, mocks, benchmarks and text, JSON and TAP reports",
	:footer = "SimpleTests - Testing framework for Ring, made with ringdoc.",
	:source = "src",
	:output = "site",
	:root = "..",
	:pages = [
		["index","Overview","Start"],
		["getting-started","Getting started","Start"],
		["guide","Guide","Start"],
		["samples","Samples","Start"],
		["api-assertions","Assertion reference","API reference"]
	]
]

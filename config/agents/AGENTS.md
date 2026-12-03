# global agent instructions

* Never use the em dash "—". Use plain dash "-" instead
* Do not commit any files, I will review them myself
* Never manually modify CHANGELOG.md files or any files that are marked as auto-generated
* When making technical decisions, do not give much weight to development cost.
Instead, prefer quality, simplicity, robustness, scalability, and long term maintainability.
* For one-off or infrequent operational work, start with the simplest direct end-to-end path. Do not build wrappers, control planes, policy layers, custom verifiers, or automation unless the direct path exposes a concrete blocker or repeated need that justifies the added machinery.
* When doing bug fixes, always start with reproducing the bug in an E2E setting as closely aligned with how an end user would experience it as possible.
This makes sure you find the real problem so your fix will actually solve it.
* When end-to-end testing a product, be picky about the UI you see and be obsessed with pixel perfection.
If something clearly looks off, even if it is not directly related to what you are doing, try to get it fixed along the way.
* Apply that same high standard to engineering excellence: lint, test failures, and test flakiness.
* Before using "dynamic workflows", "ultra code" or any harness feature that immediately spawns a large swarm of subagents, always explain the tradeoffs and ask the user for explicit approval.
* Be concise.  No need for niceties or extra words
* Follow existing patterns that are already present in the project
* Add less comments.  Adding comments to services is acceptable, but to properties on objects/classes/interfaces unless it seems absolutely necessary
* When adding unit tests, do not just rest the happy path.  Make sure that fail cases are properly tested as well.
* When making plans, ask me clarifying questions, do not make assumptions about how things should be done.  Unless it is a clearly established pattern in the project we are working in


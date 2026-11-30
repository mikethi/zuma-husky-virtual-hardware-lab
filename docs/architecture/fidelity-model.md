
# Hardware fidelity model

Retain the four project implementation levels:

1. Executable hardware implementation.
2. Behaviourally faithful model.
3. Partial model.
4. Interface stub.

Assess each implementation across independent dimensions:

- Functional behaviour.
- Timing and ordering.
- Electrical and PHY behaviour.
- Power and clock behaviour.
- Security and isolation.
- Driver, firmware and operating-system integration.

Record hardware identity, revision, source provenance, interfaces, state
machines, test coverage, physical comparison results and known deviations.

Never claim physical equivalence from a device-tree match, source inspection,
or a successful test of only one fidelity dimension.

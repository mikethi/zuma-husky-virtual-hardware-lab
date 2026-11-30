
# QEMU Zuma machine workstream

Evaluate existing AArch64 machine support and the extension points needed for
a Zuma-specific machine.

Start with the minimum coherent execution environment: CPU execution,
memory, interrupt controller, timers, console and controlled kernel handoff.
Add devices according to the validated hardware dependency graph.

A generic AArch64 machine is useful for software testing but is not a Zuma
hardware implementation.

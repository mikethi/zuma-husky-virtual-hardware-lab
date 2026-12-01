# LAB ARCHITECTURAL BOUNDARY

REUSABLE PROTOCOL CANDIDATES
- Request/acknowledge sequencing.
- Consumer-side backpressure.
- FIFO boundary and flow-control behaviour.
- Reset and disable sequencing.
- State-machine recovery and error handling.
- Assertions and verification strategies.

EARLGREY-SPECIFIC BEHAVIOUR THAT MUST NOT BE COPIED AS TITAN M2
- Earlgrey EDN entropy distribution and CSRNG semantics.
- Earlgrey register map and address decoding.
- Earlgrey top-level interconnect and endpoint wiring.
- Earlgrey reset, clock, alert and escalation implementation.
- Earlgrey entropy source and security lifecycle assumptions.

A lab-owned model must define its own interface and semantics.
It must not claim to reproduce Titan M2, Weaver, or Zuma silicon.

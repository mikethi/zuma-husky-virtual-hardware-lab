#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
PLAN="$ROOT/docs/plans/TITAN-M2-PROVENANCE-INVESTIGATION-PLAN.md"
LOG_DIR="$ROOT/cli/log"
STAMP="$(date +%Y%m%d-%H%M%S)"
LOG="$LOG_DIR/titan-m2-provenance-plan-$STAMP.log"
MARKER="TITAN_M2_PROVENANCE_INVESTIGATION_PLAN_V1"

if [[ ! -d "$ROOT/.git" && ! -f "$ROOT/.git" ]]; then
    printf 'ERROR: project Git repository not found: %s\n' "$ROOT" >&2
    exit 1
fi

mkdir -p "$ROOT/docs/plans" "$LOG_DIR"
exec > >(tee -a "$LOG") 2>&1

printf 'Titan M2 provenance investigation plan\n'
printf 'Timestamp: %s\n' "$STAMP"
printf 'Repository: %s\n' "$ROOT"
printf 'Plan: %s\n' "$PLAN"
printf 'Mode: documentation-only; no source imports modified\n'
printf '\n'

if [[ -e "$PLAN" ]]; then
    if grep -Fq "$MARKER" "$PLAN"; then
        printf 'IDEMPOTENT: plan already exists with expected marker.\n'
        printf 'Preserving existing document; no overwrite performed.\n'
        exit 0
    fi

    printf 'ERROR: destination already exists without expected marker.\n'
    printf 'Preserving it rather than overwriting: %s\n' "$PLAN"
    exit 2
fi

cat > "$PLAN" <<'PLAN'
# Titan M2 and Hardware Signal Provenance Investigation Plan

<!-- TITAN_M2_PROVENANCE_INVESTIGATION_PLAN_V1 -->

**Status:** Investigation plan; source tracing and evidence collection pending  
**Target platform:** Google Pixel 8 Pro (`husky`, Tensor G3 / `zuma`, GS301)  
**Primary reference:** Weaver/Titan recovery implementation  
**Related reference:** OpenTitan Earlgrey entropy distribution (`entropy_src → CSRNG → EDN → consumers`)  
**Scope:** Source-level evidence, interface reconstruction, provenance, and hardware-model planning

## 1. Objective

Build an evidence-backed description of the hardware-facing paths that matter to a faithful Husky/Zuma virtual hardware model.

The investigation will use two complementary reference paths:

1. **Entropy distribution:** physical or platform entropy input, CSRNG processing, EDN distribution, endpoint handshakes, and consumer behaviour.
2. **Secure storage and authentication:** Android FBE/vold, Weaver service, recovery daemon, Titan transport, Titan applet commands, and persistent storage interactions.

The goal is not to transplant Earlgrey or recovery implementation details into Zuma. The goal is to identify reusable interface and provenance patterns, then determine which details are independently supported by Zuma/Titan evidence.

The resulting model should make it possible to answer:

- Where did an input originate?
- Which hardware or software component received it?
- What transformation or state transition occurred?
- Which output was produced?
- Which component received that output?
- Which clock, reset, power, security, and storage conditions governed the operation?
- What source or experiment proves each claim?
- What remains unknown?

## 2. Reference implementation: Weaver and Titan

Primary reference repository:

- `https://github.com/leegarchat/twrp_device_google_pixels`
- Reference branch: `R12_16`
- Reference document: `docs/decrypt.md`
- Reference implementation area: `include/recovery-tensor-daemon/`

The reference describes a Rust recovery daemon with separate `common`, `storageproxy`, and `weaver` areas. It documents a Weaver service exposed as `android.hardware.weaver.IWeaver/default`, a Titan-facing path, and a separate storage-proxy path.

Treat the guide as a map to inspect, not as a substitute for the implementation or proof of Titan internals.

### 2.1 Documented component boundaries

Trace these boundaries separately:

1. **Android framework and FBE**
   - Synthetic-password and Weaver slot use.
   - Framework-facing Weaver API calls.
   - Error and retry behaviour.
   - Caller identity and service lifecycle.

2. **Vold**
   - Parsing and use of the packed `.weaver` metadata.
   - Slot selection and key-size handling.
   - Mapping between filesystem-encryption operations and Weaver requests.
   - Error handling and compatibility fallbacks.

3. **Weaver HAL/service**
   - `android.hardware.weaver.IWeaver/default`.
   - Configuration discovery.
   - Read/write request semantics.
   - Timeout, retry, throttling, and error responses.
   - Service startup and recovery availability.

4. **Recovery daemon**
   - `include/recovery-tensor-daemon/weaver/`.
   - `common/` shared protocol and transport code.
   - Request dispatch and response conversion.
   - Titan M2 and M3 protocol selection.
   - Unit tests and diagnostic paths.

5. **Titan transport**
   - Trusty TIPC and the actual transport calls.
   - Device-node selection and open/close lifecycle.
   - Request framing, response framing, timeout, and failure handling.
   - Distinguish Weaver transport from storageproxy transport.

6. **Titan applet**
   - Configuration discovery, including the documented `getConfig` path.
   - Slot/key/value geometry.
   - Read/write command semantics.
   - Applet status and error codes.
   - Persistent state and reset behaviour where evidence exists.

7. **Persistent storage**
   - RPMB and UFS interactions.
   - Identify which component actually owns each storage operation.
   - Do not assume that the documented storageproxy path is the same path used by Weaver commands.

### 2.2 M2 versus M3 must remain separate

The reference guide describes:

- **Titan M2:** a protobuf-oriented protocol path for Pixel 6–9 families, including Zuma.
- **Titan M3:** a raw-protocol path with a documented header value and fallback/selection behaviour.

The investigation must inspect the implementation before accepting those descriptions as complete protocol specifications.

Do not:
- Apply M3 framing to M2.
- Infer M2 message fields from M3.
- Treat a successful fallback as proof that both protocols are equivalent.
- Hardcode applet slot counts or key/value sizes when the applet reports configuration.
- Claim that a recovery implementation proves stock firmware uses identical internal code.

## 3. Keep the entropy and Weaver paths distinct

The Earlgrey EDN investigation and Weaver investigation share a provenance method, not a common function.

| Property | EDN reference path | Weaver/Titan reference path |
|---|---|---|
| Primary purpose | Distribute generated entropy | Secure slot-based authentication/storage operation |
| Input | Entropy source / CSRNG data | Framework or vold request |
| Main processing | CSRNG commands, buffering, arbitration, endpoint handshakes | Service conversion, transport protocol, applet operation |
| Output | Entropy data, acknowledgement, FIPS metadata | Configuration, operation result, timeout or error |
| Consumers | Hardware entropy endpoints | Android/recovery caller |
| Important state | Request/ack, CSRNG readiness, reject, FIPS state | Service state, protocol selection, applet state, slot state |
| Main evidence | RTL and top-level wiring | HAL, daemon, protocol, transport, applet-facing code |

A common ledger will describe both, but each system will retain its own signal and protocol semantics.

## 4. Provenance record schema

Create a machine-readable ledger, preferably CSV, with one record per meaningful signal, API field, protocol field, or state transition.

Required fields:

| Field | Meaning |
|---|---|
| `record_id` | Stable identifier |
| `subsystem` | Weaver, Titan transport, storageproxy, EDN, CSRNG, entropy source, or consumer |
| `component` | Source module, service, driver, applet interface, or firmware component |
| `source_revision` | Repository commit or version inspected |
| `source_file` | Exact repository-relative path |
| `source_lines` | Supporting line range |
| `interface_name` | Signal, method, command, field, or state name |
| `direction` | Input, output, bidirectional, request, response, or internal |
| `width_or_type` | Bit width, integer type, protobuf type, structure, or unknown |
| `origin` | Immediate producer |
| `destination` | Immediate consumer |
| `payload_semantics` | What the value means; never infer from its name alone |
| `transformation` | Encoding, decoding, buffering, validation, cryptographic operation, or none |
| `handshake` | Request/ack, call/return, ready/valid, or other protocol |
| `clock_domain` | Proven clock or unknown |
| `reset_domain` | Proven reset or unknown |
| `power_domain` | Proven power dependency or unknown |
| `security_boundary` | Trust boundary, caller authorization, secure-world crossing, or unknown |
| `error_behaviour` | Timeout, rejection, retry, alert, status code, or unknown |
| `evidence_class` | Evidence grade defined below |
| `confidence` | Confirmed, strong, tentative, or unknown |
| `notes` | Limitations and unresolved questions |

Never put passwords, PINs, synthetic passwords, secret keys, raw credentials, or live authentication payloads in the ledger or logs. Record field names, types, lengths, and control flow instead.

### 4.1 Evidence classes

Use these classes consistently:

- **E1 — Executed hardware evidence:** observed physical hardware behaviour with reproducible capture.
- **E2 — Executed implementation evidence:** successful build, elaboration, unit test, protocol test, or simulation with recorded revision and result.
- **E3 — Direct implementation evidence:** actual RTL, driver, service, or protocol implementation.
- **E4 — Integration evidence:** actual top-level instance or call-site wiring that connects producer and consumer.
- **E5 — Specification evidence:** design documents, interface specifications, or protocol documentation.
- **E6 — Test-only evidence:** testbench, mock, fixture, or test expectation.
- **E7 — Indirect evidence:** manifest dependency, package reference, naming match, comment, or lexical search result.

E7 alone must never establish an actual hardware connection.

A claim about Titan M2 must identify whether it is based on recovery source, AOSP/framework source, vendor interface evidence, firmware evidence, physical observation, or an inference. These are not interchangeable.

## 5. Investigation workstreams

### Workstream A — Establish the reference source and revision

1. Record the exact Weaver reference repository, branch, and commit.
2. Record the Husky/Zuma project repository revisions and submodule revisions.
3. Preserve the existing imported source trees.
4. Identify whether the reference repository is available locally or only remotely.
5. Record any missing source or binary dependencies explicitly.

**Deliverables**
- Reference revision manifest.
- Source availability report.
- List of source files requiring deeper inspection.

**Acceptance**
- Every cited implementation path has a recorded revision and file path.
- No imported source tree is modified by the investigation.

### Workstream B — Reconstruct the Weaver call path

Trace one operation at a time:

1. Framework caller.
2. Vold call site.
3. Weaver HAL method.
4. Recovery service entry point.
5. Daemon dispatch.
6. Protocol encoder.
7. Transport send.
8. Titan response receive.
9. Protocol decoder.
10. HAL/framework response.

Trace configuration discovery separately from slot read/write operations.

For every step, record:
- Method or function name.
- Input fields and types.
- Output fields and types.
- Validation and bounds checks.
- State changes.
- Timeout and retry policy.
- Error mapping.
- Caller and callee.
- Evidence class and source lines.

**Deliverables**
- Weaver call graph.
- Request/response provenance ledger.
- Configuration-discovery flow.
- Error and retry matrix.

**Acceptance**
- At least one complete configuration path and one complete slot-operation path are traced end-to-end from caller to applet-facing transport and back.
- Any unobserved boundary is marked unknown rather than filled by assumption.

### Workstream C — Reconstruct Titan M2 protocol behaviour

Inspect the M2 path independently.

1. Find protocol message definitions and generated types.
2. Identify request and response envelopes.
3. Identify command identifiers and field meanings.
4. Trace serialization and deserialization.
5. Identify transport framing separately from protobuf encoding.
6. Record sequence IDs, status values, error mapping, and timeouts if present.
7. Identify applet configuration discovery and validation.
8. Trace slot read/write semantics without recording secrets.
9. Inspect unit tests for expected request and response shapes.
10. Identify which details are specific to M2 and which are shared abstractions.

**Deliverables**
- M2 message/field inventory.
- Protocol state-machine description.
- Request/response examples with sensitive values removed.
- Test-to-implementation cross-reference.

**Acceptance**
- Every asserted M2 field is supported by a definition, encoder/decoder, or test.
- Transport framing and application payload encoding are documented separately.
- M3 behaviour is not used to fill M2 gaps.

### Workstream D — Trace Titan transport and security boundaries

Investigate:
- Trusty/TIPC endpoint selection.
- Device-node discovery and open lifecycle.
- Request/response transport functions.
- Error and timeout propagation.
- Process/service ownership.
- Access permissions and caller authorization.
- Secure-world boundary evidence.
- Reset, restart, and service recovery behaviour.
- Any interaction with `/dev/gsc0` or `/dev/citadel0`, only where actual source proves it.

Treat RPMB access through storageproxy as a separate path unless source demonstrates a shared call path.

**Deliverables**
- Transport boundary diagram.
- Device-node and endpoint inventory.
- Security boundary ledger.
- Failure/recovery state table.

**Acceptance**
- Each transport endpoint has an identified producer and consumer.
- No inferred device-node ownership or Titan internal wiring is presented as confirmed.

### Workstream E — Trace Vold, FBE metadata, and persistent state

Inspect:
- `.weaver` metadata parsing.
- Slot number extraction and byte order.
- Key-size handling and compatibility fallback.
- Mapping from FBE operations to Weaver calls.
- Configuration caching and validation.
- RPMB/storageproxy interactions.
- Format-data and Titan-wipe paths.
- Separation between normal decrypt and destructive wipe operations.

**Deliverables**
- FBE-to-Weaver call graph.
- Metadata field ledger.
- Persistent-state ownership matrix.
- Destructive-operation isolation report.

**Acceptance**
- Normal authentication/decryption is clearly separated from format-data and wipe paths.
- No destructive operation is executed as part of source inspection or testing.

### Workstream F — Find corresponding evidence in Husky/Zuma sources

Search the four imported source projects and their canonical submodules without changing them:

1. Omarchy.
2. Omamobile.
3. Linux Omamobile.
4. OpenTitan Earlgrey.

Also inspect available device-specific source and interface material for:
- Weaver HAL and VINTF declarations.
- KeyMint implementation and service configuration.
- Trusty interface and TIPC client code.
- Titan/GSC device-node references.
- Kernel drivers and device-tree nodes related to secure hardware.
- UFS and RPMB transport.
- Boot firmware and secure boot dependencies.
- Power, reset, clock, interrupt, and watchdog dependencies where supported by source.

Search results are discovery leads, not proof. For each candidate:
- Open the actual implementation.
- Trace its caller and callee.
- Identify whether it is a real Husky/Zuma path.
- Record whether the source is device-specific, generic Android, or a reference implementation.
- Record missing proprietary or unavailable firmware boundaries.

**Deliverables**
- Husky/Zuma candidate component inventory.
- Source-to-interface map.
- Missing-source and proprietary-boundary register.

**Acceptance**
- A component is called integrated only when actual wiring or call-site evidence supports the relationship.
- Generic Android support is not misrepresented as proof of Titan M2 implementation details.

### Workstream G — Compare reference patterns with Titan M2 evidence

Build a comparison matrix with these statuses:

- `MATCH_CONFIRMED`
- `PARTIAL_MATCH`
- `REFERENCE_PATTERN_ONLY`
- `CONTRADICTED`
- `UNKNOWN`
- `NOT_APPLICABLE`

Compare:
- Request/response separation.
- Configuration discovery.
- Dynamic geometry and bounds validation.
- Protocol framing and version selection.
- State-machine transitions.
- Timeout and retry handling.
- Secure transport boundary.
- Persistent-state ownership.
- Reset and restart handling.
- Error propagation.
- Auditability and provenance.

Do not mark a match merely because names are similar.

**Deliverables**
- Weaver-to-Zuma comparison matrix.
- Titan M2 confidence register.
- Open questions ranked by impact.

### Workstream H — Integrate with the broader virtual hardware lab

Use the same provenance model for:
- Entropy source and CSRNG.
- EDN endpoint interfaces.
- KeyMint/Weaver/Titan interactions.
- UFS/RPMB.
- Clock and reset controllers.
- Power management.
- Interconnect and DMA.
- Interrupts, alerts, and watchdogs.

Keep the functional models separate. Shared provenance metadata does not imply shared hardware implementation.

For each future virtual component, specify:
- Inputs and outputs.
- Protocol and state machine.
- Timing assumptions.
- Clock/reset/power dependencies.
- Error and timeout behaviour.
- Security boundary.
- Evidence and confidence.
- What is simulated versus what is physically verified.

**Deliverables**
- Cross-subsystem provenance schema.
- Component dependency graph.
- Virtual-hardware modelling backlog.

## 6. Investigation order and milestones

### Milestone 0 — Baseline and evidence discipline
- Pin source revisions.
- Confirm canonical and imported copy relationships.
- Define ledger schema and evidence classes.
- Produce a source availability report.

Exit condition: every investigation result can be tied to a revision and evidence source.

### Milestone 1 — Weaver service path
- Framework/vold call sites.
- HAL interface.
- Daemon service lifecycle.
- Configuration and slot operation flow.

Exit condition: request and response paths are traced without unresolved jumps being hidden.

### Milestone 2 — Titan M2 protocol and transport
- M2 protobuf definitions.
- Encoder/decoder.
- Transport boundary.
- Applet-facing configuration and operation semantics.

Exit condition: M2 protocol claims are tied to implementation or tests.

### Milestone 3 — Husky/Zuma source correlation
- Find device-specific HAL and service integration.
- Trace Trusty/TIPC and kernel interfaces where available.
- Correlate UFS/RPMB and secure boot dependencies.
- Identify unavailable firmware boundaries.

Exit condition: confirmed, partial, reference-only, and unknown relationships are separated.

### Milestone 4 — Entropy and security subsystem correlation
- Complete the Earlgrey entropy source → CSRNG → EDN → consumer provenance path.
- Compare its interface and state-machine patterns with the Weaver path.
- Identify which patterns are reusable for modelling and which are subsystem-specific.

Exit condition: both paths have complete, independently sourced provenance records.

### Milestone 5 — Virtual component specifications
- Write component interface contracts.
- Define state machines and error behaviour.
- Specify timing and reset assumptions.
- Identify test vectors and required validation.

Exit condition: each proposed component has explicit evidence-backed inputs, outputs, dependencies, and limitations.

## 7. Proposed project artifacts

Keep investigation outputs in project-owned directories:

- `manifests/titan-m2-reference-revisions/`
- `manifests/titan-m2-provenance/`
- `manifests/titan-m2-protocol/`
- `manifests/titan-m2-source-correlation/`
- `manifests/titan-m2-evidence/`
- `docs/specifications/TITAN-M2-WEAVER-INTERFACE.md`
- `docs/specifications/TITAN-M2-TRANSPORT-BOUNDARIES.md`
- `docs/specifications/HUSKY-SECURE-STORAGE-PROVENANCE.md`
- `docs/specifications/ENTROPY-AND-WEAVER-PROVENANCE.md`

These are proposed outputs, not claims that the files already exist.

Prefer generated CSV/JSON reports plus a human-readable Markdown report. Keep raw search output separate from curated findings. Do not append findings indiscriminately to imported repository documentation.

## 8. Validation ladder

Every result must state its validation level:

1. **Discovery:** filename, symbol, or lexical match.
2. **Source inspection:** implementation and data flow read.
3. **Connectivity:** caller/callee or RTL wiring traced.
4. **Static validation:** schema, type, build-rule, or consistency checks.
5. **Executed validation:** unit test, build, elaboration, or simulation.
6. **Hardware validation:** observed behaviour on physical Husky hardware.

A higher level must not be implied by a lower one.

A successful recovery decrypt does not by itself prove every Titan internal detail. A successful simulation does not prove physical equivalence. An unlocked device or successful flash is not boot evidence.

## 9. Safety and scope constraints

- Preserve all four imported source projects and their histories.
- Do not convert, relocate, or replace existing submodules.
- Do not modify upstream source as part of the initial investigation.
- Do not run Titan wipe, format-data, or destructive storage operations.
- Do not capture or publish credentials, PINs, synthetic passwords, keys, or raw secret material.
- Do not flash, reboot, or change device state during source-only phases.
- Do not claim proprietary Titan internals without direct evidence.
- Do not infer actual hardware connectivity from documentation or lexical matches alone.
- Record unavailable source and firmware as explicit evidence gaps.

## 10. Definition of done

The investigation is ready to inform virtual-hardware implementation when:

1. Weaver request and response paths are traced end-to-end.
2. Titan M2 protocol details are separated from M3 and generic transport code.
3. Vold/FBE metadata and persistent-state interactions are mapped.
4. Husky/Zuma-specific evidence is identified and graded.
5. The entropy/CSRNG/EDN path has an equivalent provenance ledger.
6. Every important interface has producer, consumer, payload semantics, control behaviour, and evidence.
7. Unknowns and proprietary boundaries are explicit.
8. The proposed virtual component specifications distinguish measured behaviour from reference patterns and assumptions.

The result should be a traceable model of what is known about Husky/Zuma, not a model that merely resembles Earlgrey or a recovery implementation.

PLAN

printf 'CREATED: %s\n' "$PLAN"
printf 'SIZE: '
wc -c < "$PLAN"
printf 'SHA256: '
sha256sum "$PLAN"
printf '\n'
printf 'Git status for the new plan:\n'
git -C "$ROOT" status --short -- "$PLAN"
printf '\n'
printf 'RESULT: plan created. No imported source trees, submodules, builds, device state, commits, or pushes were changed.\n'
printf 'LOG: %s\n' "$LOG"

# Titan M2 Weaver Endpoint Architecture

**Status:** Architecture proposal; not a hardware implementation
**Target platform:** Google Pixel 8 Pro (Husky), Tensor G3 (Zuma), GS301
**Scope:** Virtual modeling and future integration of the GSC-backed Weaver service

## 1. Purpose and scope

This document defines a conservative architecture for modeling the Weaver
service path associated with the Google Security Chip (GSC) on Husky.

The immediate goal is to establish explicit interfaces, state transitions,
failure semantics, security requirements, and verification boundaries before
implementing a kernel-facing transport adapter or claiming hardware fidelity.

This is not a claim that Titan M2 RTL, firmware, cryptographic internals,
anti-hammering logic, or the shipping Husky kernel ABI have been recovered.

The design separates:

1. GSA/AoC platform integration.
2. GSC GSA-NOS transport.
3. Weaver protocol and service operations.
4. Android userspace Binder/AIDL integration.
5. Virtual hardware modeling and verification.

These boundaries must remain explicit.

## 2. Platform boundary: GSA/AoC is not Weaver

The existing Husky GSA/AoC work and the GSC Weaver transport are related
platform-security concerns, but they are not interchangeable interfaces.

The existing Linux work in
[derekross/linux-omamobile PR #313](https://github.com/derekross/linux-omamobile/pull/313)
addresses Zuma GSA integration, device-tree support, mailbox and S2MPU
integration, and the Trusty AoC state-service path.

That work is not evidence that the kernel implements
`GSC_IOC_GSA_NOS_CALL`, nor does it establish a Weaver service ABI.

The AoC path should remain independently reviewable. Weaver transport
integration should be layered alongside it only after the actual GSC transport
provider and ABI have been identified.

Related project documentation:

- [Omamobile security plan](https://github.com/derekross/omamobile/blob/main/docs/SECURITY-PLAN.md)
- [Husky AoC plan](https://github.com/derekross/omamobile/blob/main/device/husky/AOC-PLAN.md)
- [Husky notes](https://github.com/derekross/omamobile/blob/main/device/husky/NOTES.md)

## 3. Recovery-derived Weaver contract

A recovery-side implementation in
[leegarchat/twrp_device_google_pixels](https://github.com/leegarchat/twrp_device_google_pixels)
provides a useful reference for tracing the software contract.

Reference revision:

`274afbe5b6273e99e370b3745dd14446e24e629d`

Relevant source paths include:

- `include/recovery-tensor-daemon/src/weaver/service.rs`
- `include/recovery-tensor-daemon/src/weaver/proto.rs`
- `include/recovery-tensor-daemon/src/weaver/gsc.rs`
- `patches/files/modified/system/vold/Weaver1.cpp`
- `patches/files/modified/system/vold/Decrypt.cpp`
- `docs/decrypt.md`

The observed recovery-side flow is:

1. Recovery reads Weaver metadata from `.weaver`.
2. The metadata contains a version byte and a four-byte big-endian slot.
3. Recovery derives the Weaver key using `PERSONALISATION_WEAVER_KEY`.
4. `vold::Weaver::WeaverVerify()` invokes the Weaver service read operation.
5. The service exposes `android.hardware.weaver.IWeaver/default`.
6. The service implementation routes `getConfig`, `read`, and `write`
   through its Weaver HAL.
7. The HAL uses a protobuf-oriented request/response path, with a raw M3
   protocol fallback in the referenced implementation.
8. The GSC transport implementation accesses `/dev/gsc0` and issues
   `GSC_IOC_GSA_NOS_CALL`.
9. The response is returned through the service and used by the recovery
   synthetic-password derivation flow.

This is evidence of the behavior of that recovery implementation. It is not
an authoritative public specification of the shipping Husky kernel ABI or
Titan M2 firmware internals.

The recovery implementation's transport details include:

- Device path: `/dev/gsc0`
- Ioctl symbol: `GSC_IOC_GSA_NOS_CALL`
- GSC application ID: `0x03`
- Maximum transfer buffer: 4096 bytes
- Descriptor size: 24 bytes
- Descriptor fields: application ID, parameter ID, argument length,
  buffer address, reply length, and call status
- Shared-buffer access is serialized with a mutex.
- A zero call status indicates transport success in that implementation.

The observed protobuf command parameter values are:

| Operation | Parameter |
|---|---:|
| getConfig | 0 |
| write | 1 |
| read | 2 |

The read response includes service error, throttle duration, and value fields.
The getConfig response includes slot count, key size, and value size.

These details must remain labeled as recovery-derived until independently
verified against the target platform implementation.

## 4. Logical Weaver endpoints

The virtual architecture exposes three logical operations:

### 4.1 getConfig

Returns the supported Weaver configuration, including slot count and key/value
size constraints.

Validation requirements:

- Validate the complete response length.
- Reject unsupported or inconsistent configuration values.
- Do not infer configuration from a different device or firmware revision.

### 4.2 read

Accepts a slot and key, and returns the service result, throttle information,
and value where applicable.

Validation requirements:

- Validate slot range.
- Validate key length.
- Validate response bounds before accessing response fields.
- Preserve the service-provided throttle duration exactly.
- Distinguish an incorrect key from transport or protocol failure.

### 4.3 write

Accepts a slot, key, and value.

Validation requirements:

- Validate slot, key, and value sizes.
- Do not blindly retry a write after an uncertain transport completion.
- Distinguish a confirmed service rejection from an unknown completion state.
- Never log secret key or value material.

These are logical service endpoints. They do not imply three independent
physical GSC channels.

## 5. Serialized GSC transport

The recovery reference serializes access to its shared transport buffer.
The virtual model should preserve that property unless target-platform evidence
demonstrates a different concurrency contract.

Proposed internal adapter boundary:

`gsc_nos_xfer(app_id, parameter_id, txbuf, txlen, rxbuf, rxlen, timeout)`

This is a proposed internal interface, not an existing kernel UAPI.

The adapter is responsible for:

- Exclusive ownership of the physical request buffer.
- Request-size and response-size validation.
- Transport timeout handling.
- Device lifecycle and disconnect handling.
- Mapping transport status without inventing Weaver service results.
- Clearing temporary transport buffers after use.

The service layer is responsible for:

- Operation encoding and decoding.
- Slot/key/value validation.
- Protocol-version handling.
- Service-level result interpretation.
- Preserving service throttle information.

No unbounded request queue should be introduced. Backpressure must be bounded
and observable.

## 6. Proposed transport state machine

The initial virtual transport state machine is:

`OFFLINE -> READY -> REQUEST_QUEUED -> IN_FLIGHT -> RESPONSE_VALIDATION -> COMPLETE -> READY`

Failure transitions:

- Timeout: `IN_FLIGHT -> FAULTED`
- Device removal: any active state -> `FAULTED`
- Malformed response: `RESPONSE_VALIDATION -> FAULTED`
- Oversized response: `RESPONSE_VALIDATION -> FAULTED`
- Explicit reset: invalidate active request and return through initialization

The model must not confuse a transport timeout with a Weaver throttle result.

A timed-out write has an uncertain completion state. It must not be
automatically retried because the first request may have reached the device.

Reset must invalidate outstanding request ownership so stale responses cannot
complete a newer operation.

Recovery from `FAULTED` must be explicit and tested. A transport fault must
not silently become a successful service response.

## 7. Error domains

Keep the following error domains distinct:

| Domain | Examples |
|---|---|
| Platform lifecycle | unavailable device, reset, removal |
| Transport | timeout, ioctl failure, transfer failure |
| Protocol | malformed header, unsupported version, invalid length |
| Weaver service | invalid slot, incorrect key, throttled operation |
| Adapter | serialization failure, buffer ownership violation |

Do not map every failure to an incorrect PIN or an ordinary Weaver response.

## 8. Earlgrey EDN: reusable endpoint design principles

Reference OpenTitan Earlgrey revision:

`3f5659549c768156f96446e503aad5201ab13d49`

Relevant source paths:

- `hw/ip/edn/README.md`
- `hw/ip/edn/doc/theory_of_operation.md`
- `hw/ip/edn/rtl/edn_ack_sm.sv`
- `hw/ip/edn/rtl/edn_main_sm.sv`
- `hw/ip/edn/rtl/edn_core.sv`
- `hw/ip/edn/rtl/edn_pkg.sv`

Earlgrey EDN is an entropy distribution network. It is not Weaver, Titan M2,
or a secure key/value storage implementation.

The useful architectural lessons are limited to endpoint control and
verification:

- Explicit request and acknowledgement handshakes.
- Acknowledgement only when data is available and accepted.
- Backpressure rather than silent request loss.
- Explicit request, wait, acknowledge, disable, and error states.
- Reset and clear sequencing.
- Separate command acknowledgement and error reporting.
- Sticky or terminal error handling where appropriate.
- Assertions for illegal transitions and protocol violations.

Do not reuse EDN's entropy datapath, CSRNG interface, entropy FIFO, FIPS
metadata, or entropy-specific security assumptions as Weaver behavior.

EDN is a control-flow and endpoint-handshake reference only.

## 9. Virtual hardware component split

The lab should keep the following components independently testable.

### 9.1 GSC transport model

Models serialized NOS calls, request descriptors, buffer bounds, transport
completion, timeouts, disconnects, and reset.

### 9.2 Weaver service model

Implements the modeled getConfig, read, and write request/response contract,
including explicit service results and throttle responses.

### 9.3 Kernel-facing adapter

Remains an integration boundary until the real Husky kernel provider, ioctl,
descriptor layout, buffer ownership, and error semantics are verified.

The recovery implementation must not be treated as sufficient proof of the
shipping kernel ABI.

### 9.4 Userspace service

Models the Android Weaver Binder/AIDL service boundary and its interaction
with the transport adapter.

### 9.5 Fault injector

Supports deterministic injection of:

- Transport timeout
- Device removal
- Reset during an active operation
- Malformed response
- Unsupported protocol version
- Oversized response
- Invalid slot
- Invalid key/value length
- Service throttle
- Uncertain write completion
- Concurrent request contention

### 9.6 Evidence recorder

Records state transitions, operation types, result categories, timestamps,
and source/configuration revisions.

It must not record PINs, Weaver keys, secret values, or raw secret payloads.

## 10. Security and correctness requirements

The implementation and model must:

1. Validate all externally supplied lengths and slot values.
2. Validate response lengths before parsing.
3. Bound all queues and buffers.
4. Serialize shared transport-buffer access.
5. Zeroize temporary key, value, protobuf, and transport buffers on all exit
   paths where the implementation language and platform permit.
6. Never log secret payloads.
7. Preserve the exact service-provided throttle duration.
8. Keep transport failure separate from incorrect-key and throttle results.
9. Never blindly retry an uncertain write.
10. Invalidate in-flight work on reset or device removal.
11. Prevent stale responses from completing newer requests.
12. Avoid production debug interfaces that expose secret material.
13. Avoid any software-only fallback that falsely claims hardware-backed
    throttling or equivalent security.
14. Record provenance for every modeled behavior.

## 11. Verification matrix

| Test | Expected behavior |
|---|---|
| getConfig success | Valid configuration returned |
| read success | Valid service response decoded |
| write success | Completion reported once |
| Invalid slot | Rejected without transport corruption |
| Invalid key length | Rejected before transport |
| Invalid value length | Rejected before transport |
| Oversized response | Protocol fault |
| Truncated response | Protocol fault |
| Unsupported version | Explicit protocol failure |
| Transport timeout | Transport failure, not throttle |
| Service throttle | Exact throttle duration preserved |
| Device removal | Active request invalidated |
| Reset in flight | Stale completion rejected |
| Concurrent operations | Shared transport remains serialized |
| Uncertain write completion | No blind retry |
| Buffer cleanup | Temporary secret material cleared |
| Secret logging | No secret payload appears in logs |

Verification should include unit tests, state-machine tests, protocol tests,
fault-injection tests, and concurrency tests.

A passing virtual test does not establish physical GSC or Titan M2 behavior.

## 12. Fidelity levels and evidence

The initial implementation should be labeled a partial virtual model.

It does not currently establish:

- Titan M2 internal state-machine behavior.
- Titan M2 cryptographic implementation.
- Hardware-backed persistence semantics.
- Actual anti-hammering implementation.
- Electrical behavior or physical timing.
- Exact firmware protocol compatibility.
- Shipping Husky kernel ABI compatibility.

A hardware-faithful claim requires evidence for each of those relevant
boundaries, not merely a successful software simulation.

Recommended evidence levels:

1. Source-derived behavior: traced to a pinned source revision.
2. Interface-derived behavior: verified against the actual platform ABI.
3. Model behavior: exercised by reproducible virtual tests.
4. Integration behavior: verified against the target kernel and userspace.
5. Physical behavior: verified through controlled device observations.

Reports must state which level each claim has reached.

## 13. Required integration gates

Before implementing or claiming a shipping-kernel Weaver transport:

1. Locate the actual Husky GKI/vendor GSC NOS-call provider, including any
   `gsa_gsc` implementation or successor.
2. Verify whether it is built in or modular.
3. Verify the actual device node and ioctl definition.
4. Verify descriptor layout, memory ownership, alignment, and transfer limits.
5. Verify transport status and error semantics.
6. Verify routing to the intended GSC application/service.
7. Verify Weaver protocol and version against authoritative source or a
   controlled trace.
8. Implement the kernel-facing adapter without conflating it with GSA/AoC.
9. Implement and test the userspace Weaver service boundary.
10. Run protocol, concurrency, timeout, reset, malformed-response, and
    zeroization tests.
11. Compare read-only physical traces where authorized.
12. Record exact kernel, module, firmware, device-tree, and recovery revisions.

The current source investigation has not established the actual shipping
Husky GSC NOS-call provider. This is an open dependency, not proof that no
such provider exists.

## 14. Implementation sequence

1. Preserve the GSA/AoC integration as a separate platform workstream.
2. Complete source discovery for the GSC transport provider.
3. Record the actual ABI and provenance in a dedicated manifest.
4. Implement the serialized transport model.
5. Implement the Weaver protocol/service model.
6. Implement the fault injector and evidence recorder.
7. Add the userspace Binder/AIDL service model.
8. Add the kernel-facing adapter only after ABI verification.
9. Run the verification matrix and publish reproducible results.
10. Update fidelity claims only when the corresponding evidence exists.

## 15. Source references

- [Recovery reference repository](https://github.com/leegarchat/twrp_device_google_pixels)
  - Revision: `274afbe5b6273e99e370b3745dd14446e24e629d`
- [OpenTitan Earlgrey](https://github.com/lowRISC/opentitan)
  - Revision: `3f5659549c768156f96446e503aad5201ab13d49`
- [Husky GSA/AoC Linux PR #313](https://github.com/derekross/linux-omamobile/pull/313)
- [Omamobile security plan](https://github.com/derekross/omamobile/blob/main/docs/SECURITY-PLAN.md)
- [Husky AoC plan](https://github.com/derekross/omamobile/blob/main/device/husky/AOC-PLAN.md)

---

**Review boundary:** This change proposes documentation and architecture only.
It does not implement a GSC driver, claim a verified Titan M2 ABI, change the
existing GSA/AoC path, or establish physical hardware behavior.

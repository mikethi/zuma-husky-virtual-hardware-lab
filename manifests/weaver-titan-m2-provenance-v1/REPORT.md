WEAVER_TITAN_M2_PROVENANCE_REPORT_V1

# Weaver / Titan M2 provenance investigation

## Investigation status

- Milestone 0 — source baseline: COMPLETE.
- Milestone 1 — recovery-side Weaver call path: SOURCE-TRACE COMPLETE; broader validation remains in progress.
- Evidence type: static inspection of source files at a pinned Git revision.
- No Titan hardware was accessed.
- No firmware, device, or imported source tree was modified.

## 1. Source baseline

Reference repository:

- Repository: `leegarchat/twrp_device_google_pixels`
- Branch: `R12_16`
- Pinned source revision: `274afbe5b6273e99e370b3745dd14446e24e629d`
- The branch and pinned revision returned matching blob IDs for the inspected source files.

This is a recovery implementation used as a reference. It is not an authoritative description of proprietary Titan M2 firmware and is not proof that the same implementation is used by stock Pixel firmware.

Repository documentation identifies the Pixel 6–9 family, including Zuma, as Titan M2 targets and describes the M2 Weaver path as protobuf. The implementation itself uses protobuf as its normal path and has a separate raw-layout fallback for M3. This is evidence of the reference implementation's design, not independent physical confirmation of the Titan generation or applet internals.

## 2. Recovery-side call path

The traced call path is:

1. Recovery `Decrypt_User_Synth_Pass()` reads the synthetic-password files and checks for a `.weaver` file.
2. `Get_Weaver_Data()` reads the slot metadata. A five-byte file is parsed as a version byte followed by a four-byte big-endian slot number.
3. Recovery derives a Weaver key from the password token using the `PERSONALISATION_WEAVER_KEY` personalization.
4. Recovery constructs `android::vold::Weaver` and obtains the Weaver key size from the service configuration.
5. `WeaverVerify()` calls the AIDL `IWeaver.read(slot, key)` path when AIDL is available. The reference client has a HIDL fallback.
6. The recovery Rust daemon exposes `android.hardware.weaver.IWeaver/default` through Binder.
7. Binder `read()` calls `WeaverHal::read()`.
8. `WeaverHal` encodes the request using the normal protobuf codec unless the M3 raw-protocol mode has been latched.
9. The GSC transport sends the applet request through `/dev/gsc0` using `GSC_IOC_GSA_NOS_CALL`.
10. The returned value is passed back through Binder and vold. Recovery derives a Weaver secret from the returned payload, combines it with the password token to form the application ID, and continues synthetic-password blob processing.

The traced path is the recovery-side implementation. The Android framework's full LockSettings/SyntheticPasswordManager call path is referenced in comments in this repository but has not yet been independently checked against a pinned AOSP source revision.

## 3. Service startup and separation of responsibilities

`recovery/root/init.recovery.pixel_common.rc` describes this order:

- Start `recovery_storageproxyd`.
- Start the KeyMint service variants.
- Wait for `/dev/gsc0`.
- Start `recovery_weaver`.

The `recovery_weaver` init service runs the `recovery-tensor-daemon weaver` subcommand, as root, with a recovery SELinux label, and is marked `oneshot`.

Important separation:

- `recovery_storageproxyd` connects to Trusty IPC and RPMB for secure storage access.
- `recovery_weaver` connects to the GSC device for the Weaver applet.
- Both are built into the same multicall binary, but they are separate subcommands and separate service paths.
- The `run` subcommand can launch both services in parallel; the init file examined here starts the services separately.

Do not model the Trusty storage proxy as part of the Titan Weaver request/response transport.

## 4. Binder service behavior

The Rust service implements the AIDL instance:

`android.hardware.weaver.IWeaver/default`

The service exposes:

- `getConfig()`
- `read(slot_id, key)`
- `write(slot_id, key, value)`

`getConfig()` returns the slot count, key size, and value size learned from the applet response. The implementation caches this geometry.

`read()` maps applet result values to the AIDL statuses:

- `OK`
- `INCORRECT_KEY`
- `THROTTLE`
- `FAILED`

For non-success read statuses, the Binder response contains no value and carries the throttle timeout where applicable. A transport or applet-processing error is logged and returned as a failed response.

`write()` is implemented in the HAL, but the recovery credential-unlock path traced in `Decrypt_User_Synth_Pass()` uses `read()`. The presence of a write method does not establish that this recovery flow enrolls or writes Weaver slots.

## 5. Software-side GSC transport contract

The inspected `gsc.rs` implementation establishes the following software-side details:

- Default device: `/dev/gsc0`.
- Weaver app ID: `0x03`.
- Maximum single transfer buffer: 4096 bytes.
- ioctl: `GSC_IOC_GSA_NOS_CALL`.
- Request descriptor: 24-byte `GsaIocNosCallReq`.
- The descriptor carries app ID, parameter ID, argument length, buffer address, reply length, and call status.
- `call_status == 0` is treated as applet success.
- The transfer buffer is protected by a mutex, serializing concurrent calls.
- The device is opened read/write and probed for one-pass-call support.

These are facts about the inspected client implementation and its expected kernel interface. They do not establish the Titan M2 firmware's internal implementation.

## 6. Protobuf command and field map

The normal Weaver codec defines:

| Operation | Command parameter |
|---|---:|
| getConfig | 0 |
| write | 1 |
| read | 2 |

The codec documents these message layouts:

| Message | Fields |
|---|---|
| getConfig response | field 1: slots; field 2: key size; field 3: value size |
| read request | field 1: slot; field 2: key bytes |
| read response | field 1: error; field 2: throttle milliseconds; field 3: value bytes |
| write request | field 1: slot; field 2: key bytes; field 3: value bytes |

The repository's `proto.rs` labels these layouts as matching the Citadel Weaver app. This is a source-code claim. Independent applet specification or firmware-level corroboration remains outstanding.

## 7. Titan M2 versus M3 handling

The reference implementation:

- Tries the protobuf `getConfig` decoder first.
- If protobuf decoding fails and the reply matches the M3 raw-layout header, it latches M3 mode for the process.
- Uses the raw M3 codec for subsequent operations after that latch.
- Learns geometry from `getConfig` rather than assuming a fixed slot count or key/value size.
- Validates slot bounds and exact key/value lengths before operations.

The reference documentation at `docs/decrypt.md:31-32` identifies Zuma in its Titan M2 target family and describes the M2 protobuf path. The source implementation's comments say Titan M behavior is unchanged by the M3 fallback.

Do not infer that this repository has revealed the complete Titan M2 wire protocol, applet state machine, cryptographic internals, or physical GSC implementation.

## 8. Source provenance ledger

The accompanying `provenance-ledger.csv` records the inspected files, exact line ranges, blob IDs, and their role in the call path.

Source links are pinned to commit `274afbe5b6273e99e370b3745dd14446e24e629d`.

## 9. Evidence classification

This milestone uses the following local classifications:

- `SRC`: direct source-code or init-configuration evidence at the pinned revision.
- `DOC`: a statement made by the reference repository's documentation.
- `TRACE`: a cross-file call-path conclusion derived from multiple `SRC` records.
- `UNVERIFIED`: a runtime, hardware, firmware, or external-source claim not established by this inspection.

A `TRACE` entry is a static source-level connection, not a runtime trace.

## 10. Outstanding work

Milestone 1 is not considered fully closed until these items are addressed:

1. Independently inspect the matching AOSP framework source for LockSettings and SyntheticPasswordManager at a pinned revision.
2. Inspect the exact Android Weaver AIDL contract and verify the expected status/timeout semantics against the corresponding interface revision.
3. Trace the kernel implementation and UAPI for `GSC_IOC_GSA_NOS_CALL`, including the `/dev/gsc0` device registration and buffer semantics.
4. Find authoritative public source or documentation that corroborates the Titan M2 applet command and protobuf field contract.
5. Compare the reference recovery implementation against the local Husky/Zuma source and device configuration without assuming the reference is identical to stock firmware.
6. Only after the software-side contract is established, design a virtual model with explicit uncertainty labels for undocumented behavior.

## 11. Validation status

Completed:

- Pinned reference revision.
- Matched inspected branch files to the pinned source revision by blob SHA.
- Traced recovery `.weaver` metadata parsing.
- Traced recovery key derivation into `WeaverVerify`.
- Traced the vold AIDL client.
- Traced Binder service registration and request mapping.
- Traced the software-side GSC ioctl call.
- Traced the normal protobuf command and field map.
- Distinguished Weaver from Trusty storageproxy.

Not completed:

- Build or compile.
- Unit tests or simulation.
- Android framework source verification.
- Kernel ioctl implementation verification.
- Titan M2 firmware inspection.
- Physical device request/response capture.
- Hardware equivalence or boot validation.

## 12. Safety boundary

No Titan wipe, format-data, erase, provisioning, enrollment, key rotation, or credential operation was performed or proposed by this milestone. No secret key, password, payload, or device response was collected. No flashing or rebooting was performed.

End of milestone report.

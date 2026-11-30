# Husky Physical Evidence and Zuma Emulation Catalog

**Evidence snapshot:** 2026-11-30
**Canonical evidence source:** [derekross/omamobile](https://github.com/derekross/omamobile), including its Husky notes, bring-up records and subsystem plans.

## 1. Purpose and evidence rules

This document imports already-recorded Husky evidence into the Zuma virtual-hardware project. It is a documentary synthesis, not a new test campaign.

The Omamobile records are treated as the accepted project evidence for the observations they explicitly describe. This does not mean every observation applies to every Pixel 8 Pro, kernel, firmware, or storage variant.

Use these distinctions:

- **DEVICE_OBSERVED:** operation explicitly observed on a physical Husky.
- **BUILD_ARTIFACT_VERIFIED:** an existing build or artifact was produced or inspected.
- **SOURCE_CONFIRMED:** established by source, device tree, configuration, or driver code; not proof of operation.
- **PARTIAL:** some part of the operation worked, with unresolved behavior.
- **FAILED:** a recorded attempt did not reach its intended state.
- **PROPOSED:** architecture or implementation plan only.
- **UNKNOWN / NOT_TESTED:** no evidence of operation in the cited records.

A driver, compatible string, register address, compiled overlay, or successful build is not by itself physical functional evidence.

Preserve the unit, date, kernel release, branch, firmware and overlay scope whenever the source records them. Do not merge observations from different phones into one fictional test run.

## 2. Physical-unit variants

The Omamobile records describe more than one physical Pixel 8 Pro:

| Variant in the records | Storage | Notes |
|---|---|---|
| Initial Husky unit | Samsung 128 GB UFS 3.1 | Baseline unit described in the bring-up records. |
| Second unit | Kioxia 256 GB UFS 4.0 | Separate storage variant; do not assume identical media behavior. |
| Third unit | Samsung 128 GB UFS 3.1 | Several later Bluetooth, haptics, torch and battery observations are explicitly attributed to this phone. |

The notes also identify the platform as Tensor G3 / Zuma / GS301, with nine CPU cores: four Cortex-A510, four Cortex-A715 and one Cortex-X3. Treat these as recorded platform facts, while keeping the exact phone and kernel provenance attached to each functional result.

## 3. Evidence index

| Subsystem | Existing recorded result | Status and boundary |
|---|---|---|
| Boot | Signed Omarchy image booted on slot B to lock screen; separate bring-up records describe ABL, kernel, initramfs and userspace progress. | Physical boot evidence, not proof of every boot path or every current source revision. |
| UFS | `ufs@13200000`; two lanes at HS-G4; userdata used as root behind a storage write guard. Samsung UFS 3.1 and Kioxia UFS 4.0 variants are recorded. | Physical storage/link evidence. Hibern8 and complete system-suspend behavior remain separate questions. |
| Display | gs-decon / DSIM / HK3 panel operation is recorded; 120 Hz operation is reported in the device matrix. | Physical display evidence. Preserve the test/kernel context for each mode result. |
| GPU | Mali-G715 using Panthor is recorded working, with ACPM GPU clock and thermal integration. | Functional evidence for the recorded driver path; not complete GPU microarchitectural or performance fidelity. |
| Touch | ST FTM5 touchscreen over SPI is recorded working on two phones. | Physical touch evidence. Does not validate the AoC/USF sensor stack. |
| Keys | GPIO power and volume keys are recorded working on two phones. | Physical GPIO/input evidence. |
| USB | CDC NCM, SSH and ACM operation are recorded. Replug/re-enumeration recovery remains unresolved. | Partial physical evidence; initial connection is not proof of recovery behavior. |
| Wi-Fi | BCM4398 PCIe Wi-Fi association, including 5 GHz, is recorded. P2P and firmware-crash recovery remain unresolved. | Partial physical evidence; not all WLAN modes. |
| Bluetooth | BCM4398D0 APM UART firmware was used; pairing and A2DP playback were heard on the third phone. | Physical Bluetooth/A2DP evidence for that phone and firmware context. HFP calling is not established. |
| Battery gauge | MAX17042 at I²C address `0x36`; voltage, current, temperature and capacity readings were surfaced. ATL pack-model selection was important to correct readings. | Physical gauge evidence. Battery model is pack-dependent; do not hardcode ATL as universal. |
| Charging | Charging and current behavior were observed under recorded conditions. A conservative 4.2 V / 1.485 A limit is documented. | Bounded charging evidence. Do not infer full USB-PD, OTG, wireless charging or complete JEITA policy. |
| Haptics | CS40L26 haptic output was physically felt. | Functional evidence for the tested haptic operation. |
| Torch | LM3644 torch was visibly switched on/off. | Functional evidence for the tested torch operation. |
| AoC / audio | AoC/GSA/Trusty path and speaker playback are recorded on a test branch and one phone. | Test-branch evidence, not blanket published-kernel support. Mic, earpiece, headset and calibration remain incomplete. |
| Thermal | One phone/kernel record reports screen-off idle temperatures of 53–57 °C across four ACPM TMU zones, and 61–62 °C while charging with CPUs idle. | One recorded operating context, not a universal thermal profile or safety limit. |
| Suspend | Local-kernel direct-freeze and systemctl-suspend sleeps are recorded. Published-kernel pre-sleep checks are distinct from demonstrated published-kernel sleep/resume. | Partial evidence; do not merge the two kernel contexts. |
| GNSS | Overlay compile/apply checks are recorded, but chip power and receiver operation are not established. | Source/build evidence only; receiver functionality remains unknown. |
| Sensors | Stage 0 work and one read-only sysfs observation are recorded. AoC/USF sensor service operation is not demonstrated. | Not functional sensor-stack evidence. |
| Modem | AP-side PCIe PHY initialization/calibration was attempted, but no L0 endpoint appeared. Modem remains on hold/offline. | Failed/partial control-path evidence, not modem operation. |
| NFC | Type 2 tag reads are recorded in an overlay-enabled test boot. | Limited tag-read evidence; not complete NFC support. |
| Camera / fingerprint | No working physical bring-up is recorded in the device matrix. | Unknown / not working in the recorded state. |

Canonical sources:

- [Husky bring-up notes](https://github.com/derekross/omamobile/blob/main/device/husky/BRINGUP-M1.md)
- [Husky general notes](https://github.com/derekross/omamobile/blob/main/device/husky/NOTES.md)
- [Omamobile device matrix](https://github.com/derekross/omamobile/blob/main/docs/DEVICES.md)
- [UFS plan](https://github.com/derekross/omamobile/blob/main/device/husky/UFS-PLAN.md)
- [AoC plan](https://github.com/derekross/omamobile/blob/main/device/husky/AOC-PLAN.md)
- [Battery notes](https://github.com/derekross/omamobile/blob/main/device/husky/BATTERY-NOTES.md)
- [GNSS plan](https://github.com/derekross/omamobile/blob/main/device/husky/GNSS-PLAN.md)
- [Sensors plan](https://github.com/derekross/omamobile/blob/main/device/husky/SENSORS-PLAN.md)
- [Modem plan](https://github.com/derekross/omamobile/blob/main/device/husky/MODEM-PLAN.md)
- [Suspend plan](https://github.com/derekross/omamobile/blob/main/device/husky/SUSPEND-PLAN.md)

## 4. UFS topology and source-backed addresses

The UFS plan records:

- Host node: `ufs@13200000`.
- GIC SPI: 466.
- Two lanes at HS-G4.
- HCI: `0x13200000`, size `0x200`.
- Vendor HCI: `0x13201100`, size `0x2000`.
- UniPro: `0x13280000`, size `0x8000`.
- UFSP: `0x132a0000`, size `0xa014`.
- PHY: `0x13204000`, size `0x4000`.
- CPort: `0x13208000`, size `0x804`.

These are source-recorded topology facts. Keep HCI, UniPro, PHY, CPort and media as distinct model components.

The storage guard's write restrictions are a software policy layered above the UFS controller. Do not model them as an intrinsic UFS hardware feature.

The observed link and root-filesystem operation do not prove hibern8 entry/exit, runtime power transitions or full system-suspend integration.

## 5. AoC, mailbox, GSA and audio topology

The AoC plan records these source-level relationships:

- AoC node `aoc@17000000`, compatible `google,aoc`.
- AoC block at `0x17000000` (32 MiB).
- AoC request block at `0x154B0000`.
- AoC S2MPU at `0x190C0000`.
- AoC SSMT at `0x19060000`.
- Reserved memory at `0x94000000`.
- Three mailbox blocks at `0x15200000`, `0x15220000` and `0x15240000`.
- 48 mailbox channels recorded in the plan.
- ACPM IPC channel 13.
- System MMU v9 path.

The plan records that applying GS201/v8 System MMU offsets to the Husky AoC SMMU reset the phone. The Zuma/Husky v9 map is therefore a critical generation boundary.

The audio path includes SPI19 CS35L41 amplifiers and I²S/TDM routing. The source plan records a native-NSS configuration fix and speaker playback through an EP6 deep-buffer route on a test branch. An EP1 UltraLL route stalled AoC firmware.

Do not infer complete audio support from that result. Microphone, earpiece, headset, calibration and full route coverage remain incomplete.

**Safety boundary:** this catalog authorizes no hardware register access. The upstream AoC plan explicitly warns against casual access to internal AoC, PCU and S2MPU regions. Preserve those restrictions.

## 6. Modem / PCIe evidence boundary

The modem plan records AP-side PCIe PHY initialization and calibration observations, but LTSSM did not reach L0, no endpoint appeared, and the link attempt timed out.

CPIF GPIO sequencing and shared-memory mapping work were staged control-path experiments while the modem remained offline. A measured additional current draw around GPIO power-on was explicitly not identified as modem current.

Model these as separate states:

1. AP PCIe controller initialization.
2. PHY power, PLL/CDR/calibration and link training.
3. Endpoint presence and enumeration.
4. CP power/reset sequencing.
5. Shared-memory and S2MPU mappings.
6. CP firmware boot.
7. Modem service and SIM operation.

The source plan remains on hold. No modem functionality should be marked operational.

## 7. Battery and pack identity

The battery notes identify MAX17042 at I²C address `0x36`, on the hsi2c_11 / USI11 path. The recorded ATL battery model was loaded from pack EEPROM in the bring-up context.

The notes also describe other possible pack vendors. Battery identity/model selection must therefore be represented as discovered or configured state, not a universal fixed constant.

Do not infer that every charger protection, JEITA policy, OTG path or wireless charging mode is active merely because gauge data or charging was observed.

## 8. Interconnect requirements for Zuma emulation

The evidence supports modeling connected paths, not just isolated register banks.

At minimum, represent:

1. CPU clusters, memory, coherent access and DMA-visible regions.
2. MMIO address decoding, access permissions, bus errors and interrupt routing.
3. Clock, reset, power-domain and thermal dependencies, including ACPM/PMU interactions.
4. AP-to-AoC mailbox and ACPM IPC paths.
5. AoC-to-GSA/Trusty, SMMU/S2MPU and reserved-memory relationships.
6. UFS host, UniPro, PHY, link states and media.
7. PCIe controller, PHY, endpoint lifecycle and firmware state.
8. USI/I²C, SPI, GPIO and pinctrl routing.
9. DWC3, USB PHY, Type-C roles and re-enumeration.
10. DECON, DSIM, panel and GPU clock/thermal dependencies.
11. Audio firmware, codec/amplifier, TDM/I²S and clock dependencies.

Every modeled edge should carry provenance and status: source-derived, physically observed, inferred, partial or unknown.

Do not infer an interconnect connection merely because two devices appear in the same device tree. Preserve initiator, bridge, target, address window, IRQ, DMA/IOMMU stream, clock/reset/power dependency and firmware endpoint.

## 9. Earlgrey reuse boundary

Imported OpenTitan Earlgrey is a reference platform, not a physical component of Husky and not an equivalent of Titan M2, Weaver, AoC or Google's security hardware.

Potentially reusable engineering patterns include:

- TL-UL request/response interfaces, decode, arbitration and backpressure.
- Register packages and generated register-top patterns.
- Explicit reset and clock sequencing.
- Interrupt aggregation and fault propagation.
- DMA address-window checks and memory protection patterns.
- Alert handling and escalation concepts.
- EDN/CSRNG entropy-distribution architecture as a reference only.
- Assertions, formal properties, scoreboards and verification infrastructure.

For every reuse, record the exact Earlgrey source commit and module, the generic behavior being reused, the Zuma target interface, protocol/register/reset/security differences, and the independent evidence needed for the adaptation.

Do not transplant Earlgrey addresses or claim that Earlgrey EDN is Titan M2, Weaver, AoC or a Husky entropy source.

## 10. Evidence-driven implementation sequence

This is a documentation and design ordering, not a request to run tests:

1. Preserve unit variants and provenance.
2. Build a source-backed Zuma address-space and interconnect graph.
3. Define initiators, targets, bridges, IRQ routes and DMA/IOMMU domains.
4. Define clock, reset, power and virtual-time services.
5. Model the serial buses, GPIO/pinctrl and mailbox transports used by observed peripherals.
6. Model UFS and USB as explicit link and recovery state machines.
7. Model AoC as a firmware-driven subsystem with mailbox, memory protection and SMMU boundaries.
8. Add display, GPU, audio, radio, battery and thermal dependencies using bounded observations.
9. Keep modem, GNSS, USF sensors, camera and fingerprint unknown or stubbed where evidence is absent.
10. Reuse Earlgrey only where a documented interface mapping exists.

## 11. Update policy

- Omamobile remains the canonical source for the imported physical bring-up records.
- Preserve exact kernel release, commit, branch, firmware, unit, overlay and date whenever available.
- Do not turn a source fact or successful build into a physical functional claim.
- Do not broaden one successful operation into full subsystem support.
- Preserve failures and unresolved states as emulator requirements.
- Documentation refreshes must not silently initiate new tests, builds, flashing or device access.

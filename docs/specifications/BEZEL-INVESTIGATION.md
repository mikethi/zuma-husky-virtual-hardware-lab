# Bezel Project Investigation

Status: Not started.

The exact Bezel project has not yet been identified.

Before selecting it as the platform foundation, investigate:

- Canonical repository URL.
- License and maintenance status.
- Supported host platforms.
- Existing QEMU integration.
- Device model architecture.
- External simulator integration.
- Process lifecycle management.
- Snapshot and restore support.
- Virtual networking and shared memory.
- Timing and synchronization.
- Extensibility and automation interfaces.
- Build and dependency requirements.

Do not assume that a project named Bezel is a hardware virtualization
framework until its actual source and documentation have been inspected.

## Decision gate

Bezel may be adopted as:
1. The complete platform foundation.
2. The orchestration and management layer.
3. An integration component alongside QEMU.
4. Not adopted, if it does not fit the requirements.

No choice is final until the investigation is complete.

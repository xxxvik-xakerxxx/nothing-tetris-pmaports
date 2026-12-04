# Nothing CMF Phone 1: Nura

Experimental [Nura](https://nura.eco/) (formerly postmarketOS) edge overlay for
`nothing-tetris` (A015, MT6878 / Dimensity 7300) and Phosh. Linux 7.2 is a
bring-up candidate; the hardware results below are from Linux 6.18.

**[Read the installation guide and FAQ before flashing](docs/INSTALL.md).**
Flashing can erase data or brick the phone. Use at your own risk; the project
is provided without warranty. See the guide's responsibility disclaimer.

## Status

Native display and touch are usable; the redraw flicker fix is in main.
Display is currently 60 Hz with software rendering. Sensors provide live
rotation, light and proximity behavior through standard iio-sensor-proxy,
with guarded cold-boot startup. Calibration and lifecycle remain incomplete.
On r189, the corrected SCP loader preserves automatic cold startup, rotation
and auto-brightness; warm reboot and power lifecycle remain incomplete.

Wi-Fi, Bluetooth, audio, charging, haptics and torch have partial support.
GNSS firmware download and a DSP WORK transition have passed a bounded native
test; physical shutdown still fails, and navigation/a position fix are not
verified. Cellular service,
camera capture and GPU acceleration are not working.

[Current status and tested versions](docs/PORT_SUMMARY.md) |
[Research and developer documentation](docs/README.md) |
[Remaining work](docs/PORT_COMPLETION_PLAN.md)

## Sources

- This repository: `main`, containing the overlay, integration packages,
  patches, tests and CI configuration.
- [U-Boot](https://github.com/xxxvik-xakerxxx/u-boot): `master`.
- [Pinned Nothing OS 4.1 sources](docs/NOTHINGOSS_SOURCES.md).
- Retired remote branches are preserved under `archive/2026-09-22/*` tags.
  Archived experiments are not implicitly part of the default image.

## Build and validation

Build kernel and install images through the repository's GitHub Actions
`CI` workflow. The separate `sensor-proxy` workflow builds/tests the sensor
backend package. A successful build is not hardware validation.

Cheap local source validation:

```sh
sh scripts/validate-pmaports-overlay.sh
```

Verify the selected artifact's source commit, BUILD-MANIFEST and SHA256SUMS
before installation. A clean userdata flash destroys its contents. Preserve
stock firmware/calibration partitions and the recovery slot.

The CI manifest's generic minimum U-Boot is not the sensor-ready profile.
Use the exact loader prerequisites in
[the sensor startup guide](docs/SENSOR_INTEGRATION_PATCH.md); do not downgrade
the working SCP loader based only on that generic minimum.

## Layout

- `pmaports/`: device, kernel and firmware overlay.
- `integrations/sensor-proxy/`: native HF backend and optional APK.
- `patches/`: subsystem prerequisites and source-level validation.
- [`scripts/`](scripts/README.md), `ci/`: validation, diagnostics and build configuration.
- `docs/`: current status, maintained research and reproducible test boundaries.

No factory calibration, unique device identity, firmware dumps or generated
images belong in this repository.

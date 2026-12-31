# OCS-only baseline (OCS-01)

Captured on 2026-12-31 for the `ocs-dev` branch baseline.

## Build identity

| Field | Value |
| --- | --- |
| Branch | `feat/ocs-01-baseline` |
| Revision | `380a85aec1b2f074c5628badd8da2d789709ce60` |
| Platform | `ocs-kvm` |
| Architecture | `amd64` (`x86_64`) |
| Kernel | `6.18.33.2-microsoft-standard-WSL2` |
| Build flags | `NOBOOKWORM=1`, `BLDENV=trixie`, `PLATFORM_ARCH=amd64` |

The Make configuration was also inspected with `make -f slave.mk -pn
PLATFORM=ocs-kvm PLATFORM_ARCH=amd64 BLDENV=trixie NOBOOKWORM=1`.
This resolved the OCS recipe variables below without building image artifacts.

## Normal image inputs

The resolved normal OCS Docker image list is identical for the installer, KVM,
and raw recipes:

- `docker-bmp-watchdog.gz`
- `docker-sonic-bmp.gz`
- `docker-dash-ha.gz`
- `docker-database.gz`
- `docker-eventd.gz`
- `docker-fpm-frr.gz`
- `docker-gnmi-sidecar.gz`
- `docker-gnmi-watchdog.gz`
- `docker-sonic-gnmi.gz`
- `docker-hft.gz`
- `docker-lldp.gz`
- `docker-mux.gz`
- `docker-nat.gz`
- `docker-orchagent.gz`
- `docker-sonic-otel.gz`
- `docker-sonic-p4rt.gz`
- `docker-platform-monitor.gz`
- `docker-restapi-sidecar.gz`
- `docker-router-advertiser.gz`
- `docker-sflow.gz`
- `docker-snmp.gz`
- `docker-sonic-mgmt-framework.gz`
- `docker-sysmgr.gz`
- `docker-teamd.gz`
- `docker-syncd-ocs-kvm.gz`

Resolved target composition:

| Target | `_DOCKERS` | `_INSTALLS` | `_LAZY_INSTALLS` |
| --- | --- | --- | --- |
| `sonic-ocs-kvm.bin` | Normal OCS installed Docker list | `systemd-sonic-generator_1.0.0_amd64.deb`, `sonic-cli-filter_1.0.0_all.deb` | `sonic-platform-ocs-kvm-ocs-v_1.0_amd64.deb` |
| `sonic-ocs-kvm.img.gz` | Normal OCS installed Docker list | `systemd-sonic-generator_1.0.0_amd64.deb`, `sonic-cli-filter_1.0.0_all.deb` | `sonic-platform-ocs-kvm-ocs-v_1.0_amd64.deb` |
| `sonic-ocs-kvm.raw` | Normal OCS installed Docker list | `systemd-sonic-generator_1.0.0_amd64.deb` | none |

## Debug image inputs

The default baseline has `INSTALL_DEBUG_TOOLS` unset, so normal image inputs
were selected. The resolved debug Docker list is:

- `docker-bmp-watchdog-dbg.gz`
- `docker-sonic-bmp-dbg.gz`
- `docker-dash-ha-dbg.gz`
- `docker-database-dbg.gz`
- `docker-eventd-dbg.gz`
- `docker-fpm-frr-dbg.gz`
- `docker-gnmi-sidecar-dbg.gz`
- `docker-gnmi-watchdog-dbg.gz`
- `docker-sonic-gnmi-dbg.gz`
- `docker-hft-dbg.gz`
- `docker-lldp-dbg.gz`
- `docker-mux-dbg.gz`
- `docker-nat-dbg.gz`
- `docker-orchagent-dbg.gz`
- `docker-sonic-otel-dbg.gz`
- `docker-sonic-p4rt-dbg.gz`
- `docker-platform-monitor-dbg.gz`
- `docker-restapi-sidecar-dbg.gz`
- `docker-router-advertiser-dbg.gz`
- `docker-sflow-dbg.gz`
- `docker-snmp-dbg.gz`
- `docker-sonic-mgmt-framework-dbg.gz`
- `docker-sysmgr-dbg.gz`
- `docker-teamd-dbg.gz`
- `docker-syncd-ocs-kvm-dbg.gz`

When `INSTALL_DEBUG_TOOLS=y`, the installer and KVM recipes add this list and
remove matching non-debug counterparts from the normal Docker list; the raw
recipe retains its normal `SONIC_INSTALL_DOCKER_IMAGES` composition.

## Key global build registrations

The resolved OCS database showed the following registered categories. These
are baseline global registrations, not evidence that every item is in the
selected OCS image closure.

`SONIC_DOCKER_IMAGES` includes the normal installed set plus base/config
images and additional registered containers for DHCP relay/server, MACsec,
LLDP, MUX/NAT, BMP, FRR, REST API, Redfish, and TeamD.

`SONIC_MAKE_DEBS` includes 40 registered package/make targets, including
FRR, DHCP relay, libteam, LLDP, sFlow, P4RT, OCS libsai support, SSH,
platform monitoring dependencies, and the OCS platform package.

`SONIC_DPKG_DEBS` includes 40 registered dpkg targets, including
`dash-ha`, DHCP relay/monitor, ICCP, STP, BMP, libSAI Redis, SWSS, syncd,
FRR management, sysmgr, platform packages, and CLI filtering.

`SONIC_PYTHON_WHEELS` includes 39 registered wheels, including config
management, DHCP utilities, FRR management, BMP services, PMON modules,
utilities, YANG management/models, and platform common APIs.

The expanded machine-readable baseline can be regenerated with:

```bash
tools/ocs-baseline.sh target/ocs-baseline.txt
```

The script captures two separate Make resolutions:
`INSTALL_DEBUG_TOOLS` unset for normal inputs and
`INSTALL_DEBUG_TOOLS=y` for debug inputs. It also records selected build
configuration values and all six OCS target image composition categories.

## Baseline failure

`make configure PLATFORM=ocs-kvm` was attempted. It was blocked in this WSL2
Docker environment while preparing the sonic slave container:

```text
docker: Error response from daemon: invalid mode: /mount
sudo: a terminal is required to read the password
sudo: a password is required
cp: target '/usr/local/share/buildinfo/' is not a directory
```

This is recorded as an environment/build-baseline failure, not an OCS-01
conversion regression. No image build or runtime boot baseline was available
from this environment.

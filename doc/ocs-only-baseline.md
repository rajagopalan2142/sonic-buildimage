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
| Resolved image version | `feat_ocs-01-baseline.0-380a85aec` |

The inventory below is from Make-expanded variables for
`PLATFORM=ocs-kvm PLATFORM_ARCH=amd64 BLDENV=trixie NOBOOKWORM=1`. It records
configured build inputs and registrations, not an inspection of built image
contents. The normal and debug image compositions were resolved separately.

## OCS-01 normal image inputs (before OCS-02)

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

| Target | `_DOCKERS` | `_INSTALLS` | `_LAZY_INSTALLS` | `_LAZY_BUILD_INSTALLS` |
| --- | --- | --- | --- | --- |
| Installer `sonic-ocs-kvm.bin` | 25 normal installed images above | `systemd-sonic-generator_1.0.0_amd64.deb`, `sonic-cli-filter_1.0.0_all.deb` | `sonic-platform-ocs-kvm-ocs-v_1.0_amd64.deb` | empty |
| KVM `sonic-ocs-kvm.img.gz` | 25 normal installed images above | `systemd-sonic-generator_1.0.0_amd64.deb`, `sonic-cli-filter_1.0.0_all.deb` | `sonic-platform-ocs-kvm-ocs-v_1.0_amd64.deb` | empty |
| Raw `sonic-ocs-kvm.raw` | 25 normal installed images above | `systemd-sonic-generator_1.0.0_amd64.deb` | empty | empty |

## OCS-01 debug image inputs (before OCS-02)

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

Target-by-target debug resolution:

| Target | `_DOCKERS` when `INSTALL_DEBUG_TOOLS=y` |
| --- | --- |
| Installer `sonic-ocs-kvm.bin` | 25 debug images listed above |
| KVM `sonic-ocs-kvm.img.gz` | 25 debug images listed above |
| Raw `sonic-ocs-kvm.raw` | The same 25 normal images listed above; raw does not select debug images |

Installer/KVM substitute the matching debug images for normal images. The
raw recipe directly uses `SONIC_INSTALL_DOCKER_IMAGES`, regardless of the
debug flag. Install and lazy-install package inputs remain the same in both
resolutions; all three targets have empty `_LAZY_BUILD_INSTALLS`.

## Key global build registrations

These are global build registrations resolved for the OCS platform selection.
They are not all in the OCS image closure. `SONIC_DOCKER_IMAGES` has 43 entries;
the separate `SONIC_INSTALL_DOCKER_IMAGES` list above has 25.

### Complete global Docker image registration

```text
docker-base-bookworm.gz
docker-base-bullseye.gz
docker-base-trixie.gz
docker-bmp-watchdog.gz
docker-sonic-bmp.gz
docker-config-engine-bookworm.gz
docker-config-engine-bullseye.gz
docker-config-engine-trixie.gz
docker-dash-ha.gz
docker-database.gz
docker-dhcp-relay.gz
docker-dhcp-server.gz
docker-eventd.gz
docker-fpm-frr.gz
docker-gnmi-sidecar.gz
docker-gnmi-watchdog.gz
docker-sonic-gnmi.gz
docker-hft.gz
docker-lldp.gz
docker-macsec.gz
docker-mux.gz
docker-nat.gz
docker-orchagent.gz
docker-sonic-otel.gz
docker-sonic-p4rt.gz
docker-platform-monitor.gz
docker-restapi-sidecar.gz
docker-restapi-watchdog.gz
docker-sonic-restapi.gz
docker-router-advertiser.gz
docker-sflow.gz
docker-snmp.gz
docker-sonic-mgmt-framework.gz
docker-sonic-mgmt.gz
docker-sonic-redfish.gz
sonic-sdk-buildenv.gz
sonic-sdk.gz
docker-swss-layer-bookworm.gz
docker-swss-layer-bullseye.gz
docker-swss-layer-trixie.gz
docker-sysmgr.gz
docker-teamd.gz
docker-syncd-ocs-kvm.gz
```

### Complete `SONIC_MAKE_DEBS` registration (43)

```text
bash_5.2.37-2_amd64.deb
libsai_1.0.0_amd64.deb
flashrom_0.9.7_amd64.deb
frr_10.7.1-sonic-0_amd64.deb
ifupdown2_3.0.0-1_all.deb
initramfs-tools_0.142_all.deb
iproute2_6.15.0-1+sonic.0_amd64.deb
iptables_1.8.9-2_amd64.deb
isc-dhcp-relay_4.4.3-P1-2_amd64.deb
kdump-tools_1.10.7_amd64.deb
libnl-3-200_3.7.0-0.2+b1sonic1_amd64.deb
libteam5_1.31-1_amd64.deb
python3-libyang_3.1.0-1_amd64.deb
libyang3_3.12.2-1_amd64.deb
linux-headers-6.12.94+deb13-common-sonic_6.12.94-1_all.deb
lldpd_1.0.16-1+deb12u1_amd64.deb
lm-sensors_3.6.0-7.1_amd64.deb
makedumpfile_1.8.0-1_amd64.deb
monit_5.34.3-1_amd64.deb
libmpdec2_2.4.2-2_amd64.deb
openssh-server_10.0p1-7_amd64.deb
p4lang-pi_0.1.3-2_amd64.deb
p4lang-bmv2_1.15.0-9_amd64.deb
p4lang-p4c_1.2.4.2-3_amd64.deb
sonic-p4rt_0.0.1_amd64.deb
libpam-radius-auth_1.4.1-1_amd64.deb
libnss-radius_1.0.1-1_amd64.deb
rasdaemon_0.6.8-1_amd64.deb
rsyslog_8.2504.0-1+deb13u2_amd64.deb
sedutil_1.15-5ad84d8_amd64.deb
hsflowd_2.1.26-1_amd64.deb
sflowtool_6.11_amd64.deb
psample_1.1-1_amd64.deb
socat_1.8.0.3-1+deb13u1_amd64.deb
sonic-device-data_1.0-1_all.deb
symcrypt-openssl_1.8.0-24-gd744cf2-4_amd64.deb
bmcweb_1.0.0_amd64.deb
libtac2_1.4.1-1_amd64.deb
libnss-tacplus_1.0.4-1_amd64.deb
audisp-tacplus_1.0.2_amd64.deb
libthrift-0.11.0_0.11.0-4_amd64.deb
libthrift0_0.14.1_amd64.deb
wpasupplicant_2.9.0-14_amd64.deb
```

### Complete `SONIC_DPKG_DEBS` registration (40)

```text
dash-ha_1.0.0_amd64.deb
sonic-dhcp4relay_1.0.0-0_amd64.deb
sonic-dhcpmon_1.0.0-0_amd64.deb
sonic-dhcp6relay_1.0.0-0_amd64.deb
sonic-eventd_1.0.0-0_amd64.deb
iccpd_0.0.5_amd64.deb
sonic-linkmgrd_1.0.0-1_amd64.deb
python-ptf_0.9-1_all.deb
sonic-rest-api_1.0.1_amd64.deb
libsairedis_1.0.0_amd64.deb
sonic-bmp_0.1_amd64.deb
sonic-containercfgd-rs_1.0.0_amd64.deb
sonic-ctrmgrd-rs_1.0.0_amd64.deb
libdashapi_1.0.0_amd64.deb
libnexthopgroup_1.0.0_amd64.deb
genl-packet-module_1.0-1_amd64.deb
genl-packet-tools_1.0-1_amd64.deb
sonic-host-services-data_1.0-1_all.deb
sonic-host-services-rs_1.0.0_amd64.deb
libgenl-packet_1.0-1_amd64.deb
sonic-mgmt-common_1.0.0_amd64.deb
sonic-mgmt-framework_1.0-01_amd64.deb
sonic-nettools_0.0.1-0_amd64.deb
sonic-thermalctld-rs_1.0.0_amd64.deb
sonic-dbus-bridge_1.0.0_amd64.deb
stp_1.0.0_amd64.deb
sonic-supervisord-utilities-rs_1.0.0_amd64.deb
sonic-utilities-data_1.0-1_all.deb
sonic-ztp_1.0.0_all.deb
libswsscommon_1.0.0_amd64.deb
swss_1.0.0_amd64.deb
syncd_1.0.0_amd64.deb
syslog-counter_1.0.0_amd64.deb
sysmgr_1.0.0_amd64.deb
systemd-sonic-generator_1.0.0_amd64.deb
bash-tacplus_1.0.0_amd64.deb
sonic-gnmi_0.1_amd64.deb
sonic-platform-pddf_1.1_amd64.deb
sonic-platform-ocs-kvm-ocs-v_1.0_amd64.deb
sonic-cli-filter_1.0.0_all.deb
```

### Complete `SONIC_PYTHON_WHEELS` registration (39)

```text
asyncsnmp-2.1.0-py3-none-any.whl
sonic_d-2.0.0-py3-none-any.whl
ptf-0.10.0.post0-py3-none-any.whl
redis_dump_load-1.1-py3-none-any.whl
scapy-2.6.1.dev0-py3-none-any.whl
sonic_bmcctld-1.0.0-py3-none-any.whl
sonic_chassisd-1.0.0-py3-none-any.whl
sonic_config_engine-1.0-py3-none-any.whl
sonic_containercfgd-1.0-py3-none-any.whl
sonic_ctrmgrd-1.0.0-py3-none-any.whl
sonic_dhcp_utilities-1.0.0-py3-none-any.whl
sonic_frr_mgmt_framework-1.0-py3-none-any.whl
sonic_host_services-1.0-py3-none-any.whl
sonic_ledd-1.1-py2-none-any.whl
sonic_ledd-1.1-py3-none-any.whl
sonic_pcied-1.0-py3-none-any.whl
sonic_platform_common-1.0-py3-none-any.whl
sonic_psud-1.0-py2-none-any.whl
sonic_psud-1.0-py3-none-any.whl
sonic_py_common-1.0-py3-none-any.whl
sonic_sensormond-1.0-py3-none-any.whl
sonic_stormond-1.0-py3-none-any.whl
sonic_supervisord_utilities-1.0-py3-none-any.whl
sonic_syseepromd-1.0-py2-none-any.whl
sonic_syseepromd-1.0-py3-none-any.whl
sonic_thermalctld-1.0-py2-none-any.whl
sonic_thermalctld-1.0-py3-none-any.whl
sonic_utilities-1.2-py3-none-any.whl
sonic_xcvrd-1.0-py2-none-any.whl
sonic_xcvrd-1.0-py3-none-any.whl
sonic_yang_mgmt-1.0-py3-none-any.whl
sonic_yang_models-1.0-py3-none-any.whl
sonic_ycabled-1.0-py3-none-any.whl
sonic_bgpcfgd-1.0-py3-none-any.whl
sonic_bmpcfgd_services-1.0-py3-none-any.whl
supervisor-4.3.0-py2.py3-none-any.whl
swsssdk-2.0.1-py3-none-any.whl
system_health-1.0-py3-none-any.whl
sonic_platform_pddf_common-1.0-py3-none-any.whl
```

The expanded machine-readable baseline can be regenerated with:

```bash
tools/ocs-baseline.sh target/ocs-baseline.txt
```

The script captures two separate Make resolutions:
`INSTALL_DEBUG_TOOLS` unset for normal inputs and
`INSTALL_DEBUG_TOOLS=y` for debug inputs. It also records selected build
configuration values and all six OCS target image composition categories.

## OCS-02 image allowlist and package closure

OCS image recipes now select an explicit platform-scoped allowlist instead of
`SONIC_INSTALL_DOCKER_IMAGES`. The selected runtime containers are:

```text
docker-database.gz
docker-eventd.gz
docker-gnmi-sidecar.gz
docker-gnmi-watchdog.gz
docker-sonic-gnmi.gz
docker-orchagent.gz
docker-sonic-otel.gz
docker-platform-monitor.gz
docker-snmp.gz
docker-sonic-mgmt-framework.gz
docker-sysmgr.gz
docker-syncd-ocs-kvm.gz
```

For installer and KVM images with `INSTALL_DEBUG_TOOLS=y`, the same twelve
containers are selected with `-dbg.gz` suffixes. The raw image uses the normal
twelve-container list with either debug setting, preserving its existing
normal-only behavior. Installer and KVM share the same explicit `_INSTALLS`
and `_LAZY_INSTALLS`; raw retains its documented smaller package install list.

The allowlist retains the OCS `syncd`/SAI, database and SWSS/orchagent control
path, platform monitor/HAL, event and system management, and the selected
gNMI, SNMP, management-framework, and OpenTelemetry interfaces. The following
thirteen images from the former global installed list are omitted:

```text
docker-bmp-watchdog.gz
docker-sonic-bmp.gz
docker-dash-ha.gz
docker-fpm-frr.gz
docker-hft.gz
docker-lldp.gz
docker-mux.gz
docker-nat.gz
docker-sonic-p4rt.gz
docker-restapi-sidecar.gz
docker-router-advertiser.gz
docker-sflow.gz
docker-teamd.gz
```

This is an image-level selection, not deletion of shared package or Docker
recipes. The Make image target's Docker prerequisites now follow only the
allowlisted containers. Their declared `_DEPENDS`, `_INSTALL_DEBS`,
`_INSTALL_PYTHON_WHEELS`, and debug `_DBG_DEPENDS`, plus the common
`SONIC_INSTALLER_IMAGE_DEBS` and per-image package dependency closure, remain
the selected image's package/wheel inputs. Global `SONIC_MAKE_DEBS`,
`SONIC_DPKG_DEBS`, and `SONIC_PYTHON_WHEELS` registrations are intentionally
unchanged so other targets can continue using them; their presence in the
global build registry does not make them dependencies of these OCS image
targets.

The shared platform-monitor recipe ordinarily adds
`sonic-stormond-rs` and `sonic_stormond` for Ethernet storm-control
monitoring. OCS filters those package and wheel dependencies from its
platform-monitor container while retaining its other HAL daemons. This is a
container dependency change only; the shared package and wheel build
registrations remain available to other platforms.

The baseline capture script now prints the OCS-scoped allowlists and each
selected container's package/wheel prerequisite declarations alongside the
global registration lists. It also prints `SONIC_PACKAGES_LOCAL` and the OCS
service feature flags so the platform-specific package filtering and feature
defaults can be checked:

```bash
tools/ocs-baseline.sh target/ocs-baseline.txt
```

## OCS-03 packet-service defaults

The OCS target continues to use the twelve-container OCS allowlist documented
above. In addition, `platform/ocs-kvm/ocs-image.mk` removes packet-service
containers from `SONIC_PACKAGES_LOCAL` and sets their `INCLUDE_*` flags to `n`.
This prevents installer generation from producing units for services outside
the OCS allowlist without removing shared Docker/package recipes used by other
platforms. The flags cover BMP, DHCP relay/server, LLDP, TeamD/STP, router
advertisement, MUX/NAT, MACsec, sFlow, P4RT, HFT, DASH HA, and REST API; BGP
is held down separately.

The shared init-config template now honors the DHCP-relay flag while retaining
its former default when other platforms do not set that flag. For OCS, the
packet-oriented CRM, flex-counter, and BGP-global tables are omitted; BGP and
PFC watchdog start defaults are disabled. The OCS topology startup still
generates CONFIG_DB from its topology data and runs the management-interface
hook; only the BGP config generation hook was removed. Management DHCP, SSH,
serial console, logging, the OCS config loader, syncd, and platform-monitor/HAL
are retained.

Make-variable capture confirms all three target `_DOCKERS` lists resolve to
the twelve OCS containers in both normal and debug selections, excluded
service flags resolve to `n`, and normal/debug `SONIC_PACKAGES_LOCAL`
resolutions exclude the packet-service image variants. The capture records
that list for future build environments as well. This host cannot complete
configure or boot an image (see the failures below), so runtime
service/management behavior has not yet been revalidated after OCS-03.

## OCS-04 CLI and schema surface

The OCS CLI denylist now covers packet-switch commands for routing, DHCP
relay/server, port channels, QoS, STP/TeamD, and the other disabled OCS
features. `show interfaces` is retained rather than hiding the entire command
group, and the management configuration commands `config interface` and
`config hostname` remain available. Dotted `show`/`clear` IP route and BGP
entries filter nested packet-routing commands without hiding sibling
management-oriented commands.

The OCS CONFIG_DB and STATE_DB YANG models remain packaged as
`sonic-ocs.yang` and `sonic-ocs-states.yang`. Automated filter tests exercise
blocked and retained command groups and verify those OCS models are registered
for packaging. The `sonic-utilities` source submodule is uninitialized in this
checkout, so actual component command registration cannot be tested here; no
new OCS CLI commands or component-source changes were introduced.

## Baseline failure

### Configure attempt

Command: `make --no-print-directory configure PLATFORM=ocs-kvm` (default
Bookworm configure pass; no `NOBOOKWORM=1` supplied).

It did not produce a clean completed configure. Docker reported
`invalid mode: /mount` while processing the builder bind mount. The checkout
path contains a colon (`.../rajagopalan2142:ocs-dev/...`), and
[`Makefile.work`](../Makefile.work) constructs the mount as
`"$(PWD):/sonic"`; Docker's `-v` syntax also uses colons as separators, so the
workspace path is incompatible unless the build is moved to a colon-free path
or the mount is expressed with a syntax that supports it. The command then
continued into the sonic-slave-bookworm image build, which was interrupted
while still running; treat configure as **incomplete**, not passed.

### Make-variable capture diagnostics

The direct capture command used by `tools/ocs-baseline.sh` expands variables
with Make, but Makefile parse-time shell commands also run. On this host they
reported:

- `sudo: a terminal is required` / `sudo: a password is required` while build
  setup attempted privileged operations.
- `cp: target '/usr/local/share/buildinfo/' is not a directory`, missing
  `/usr/local/share/buildinfo/scripts/buildinfo_base.sh`, and a
  `PermissionError` creating `/usr/local/share/buildinfo`.
- Failed writes to `/versions/versions-deb` and `/versions/versions-web`.
- Missing component/submodule paths under `src/` (including SAI test paths,
  platform daemons, DHCP relay, host-services data, and genl-packet).

Despite these diagnostics, the variable-capture command returned status 0 and
printed the resolved registration/image lists. Treat those lists as the
Make-expanded configuration available in this checkout, not as proof that
packages built or that all submodule-derived inputs were fully initialized.
The capture emits diagnostics on stderr; an exit status of zero alone is not
a clean-environment check.

No image build, generated service/package manifest inspection, or runtime boot
baseline was completed. These environment and checkout limitations are
pre-existing baseline gaps, not regressions attributable to subsequent OCS
pruning tasks.

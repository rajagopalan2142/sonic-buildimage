#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${1:-$ROOT/ocs-baseline.txt}"

cd "$ROOT"

TMP_MAKE="$(mktemp)"
trap 'rm -f "$TMP_MAKE"' EXIT

cat >"$TMP_MAKE" <<'EOF'
print-ocs-baseline:
	@printf 'CONFIGURED_PLATFORM=%s\n' '$(CONFIGURED_PLATFORM)'
	@printf 'CONFIGURED_ARCH=%s\n' '$(CONFIGURED_ARCH)'
	@printf 'SONIC_IMAGE_VERSION=%s\n' '$(SONIC_IMAGE_VERSION)'
	@printf 'ROUTING_STACK=%s\n' '$(ROUTING_STACK)'
	@printf 'INCLUDE_MGMT_FRAMEWORK=%s\n' '$(INCLUDE_MGMT_FRAMEWORK)'
	@printf 'INCLUDE_SYSTEM_GNMI=%s\n' '$(INCLUDE_SYSTEM_GNMI)'
	@printf 'INCLUDE_SYSTEM_OTEL=%s\n' '$(INCLUDE_SYSTEM_OTEL)'
	@printf 'INCLUDE_SYSTEM_EVENTD=%s\n' '$(INCLUDE_SYSTEM_EVENTD)'
	@printf 'INCLUDE_SNMP=%s\n' '$(INCLUDE_SNMP)'
	@printf 'INCLUDE_DASH_HA=%s\n' '$(INCLUDE_DASH_HA)'
	@printf 'INCLUDE_LLDP=%s\n' '$(INCLUDE_LLDP)'
	@printf 'INCLUDE_HFT=%s\n' '$(INCLUDE_HFT)'
	@printf 'INCLUDE_ICCPD=%s\n' '$(INCLUDE_ICCPD)'
	@printf 'INCLUDE_MACSEC=%s\n' '$(INCLUDE_MACSEC)'
	@printf 'INCLUDE_MUX=%s\n' '$(INCLUDE_MUX)'
	@printf 'INCLUDE_NAT=%s\n' '$(INCLUDE_NAT)'
	@printf 'INCLUDE_P4RT=%s\n' '$(INCLUDE_P4RT)'
	@printf 'INCLUDE_RESTAPI=%s\n' '$(INCLUDE_RESTAPI)'
	@printf 'INCLUDE_REDFISH=%s\n' '$(INCLUDE_REDFISH)'
	@printf 'INCLUDE_SFLOW=%s\n' '$(INCLUDE_SFLOW)'
	@printf 'INCLUDE_STP=%s\n' '$(INCLUDE_STP)'
	@printf 'INCLUDE_SYSTEM_BMP=%s\n' '$(INCLUDE_SYSTEM_BMP)'
	@printf 'INCLUDE_TEAMD=%s\n' '$(INCLUDE_TEAMD)'
	@printf 'INCLUDE_ROUTER_ADVERTISER=%s\n' '$(INCLUDE_ROUTER_ADVERTISER)'
	@printf 'INCLUDE_DHCP_RELAY=%s\n' '$(INCLUDE_DHCP_RELAY)'
	@printf 'INCLUDE_DHCP_SERVER=%s\n' '$(INCLUDE_DHCP_SERVER)'
	@printf 'ENABLE_PFCWD_ON_START=%s\n' '$(ENABLE_PFCWD_ON_START)'
	@printf 'SHUTDOWN_BGP_ON_START=%s\n' '$(SHUTDOWN_BGP_ON_START)'
	@printf 'SONIC_PACKAGES_LOCAL\n'; $(foreach v,$(SONIC_PACKAGES_LOCAL),printf '%s\n' '$(v)';)
	@printf 'SONIC_DOCKER_IMAGES\n'; $(foreach v,$(SONIC_DOCKER_IMAGES),printf '%s\n' '$(v)';)
	@printf 'SONIC_INSTALL_DOCKER_IMAGES\n'; $(foreach v,$(SONIC_INSTALL_DOCKER_IMAGES),printf '%s\n' '$(v)';)
	@printf 'SONIC_INSTALL_DOCKER_DBG_IMAGES\n'; $(foreach v,$(SONIC_INSTALL_DOCKER_DBG_IMAGES),printf '%s\n' '$(v)';)
	@printf 'OCS_INSTALL_DOCKER_IMAGES\n'; $(foreach v,$(OCS_INSTALL_DOCKER_IMAGES),printf '%s\n' '$(v)';)
	@printf 'OCS_INSTALL_DOCKER_DBG_IMAGES\n'; $(foreach v,$(OCS_INSTALL_DOCKER_DBG_IMAGES),printf '%s\n' '$(v)';)
	@printf 'SONIC_MAKE_DEBS\n'; $(foreach v,$(SONIC_MAKE_DEBS),printf '%s\n' '$(v)';)
	@printf 'SONIC_DPKG_DEBS\n'; $(foreach v,$(SONIC_DPKG_DEBS),printf '%s\n' '$(v)';)
	@printf 'SONIC_PYTHON_WHEELS\n'; $(foreach v,$(SONIC_PYTHON_WHEELS),printf '%s\n' '$(v)';)
	@printf 'SONIC_INSTALLER_IMAGE_DEBS\n'; $(foreach v,$(SONIC_INSTALLER_IMAGE_DEBS),printf '%s\n' '$(v)';)
	@printf 'SONIC_INSTALLER_BASE_WHEELS\n'; $(foreach v,$(SCAPY) $(SONIC_UTILITIES_PY3) $(SONIC_PY_COMMON_PY2) $(SONIC_PY_COMMON_PY3) $(SONIC_CONFIG_ENGINE_PY2) $(SONIC_CONFIG_ENGINE_PY3) $(SONIC_PLATFORM_COMMON_PY3),printf '%s\n' '$(v)';)
	@printf 'OCS_NORMAL_DOCKER_PACKAGE_CLOSURE\n'; $(foreach image,$(OCS_INSTALL_DOCKER_IMAGES),printf '%s _DEPENDS %s _INSTALL_DEBS %s _PYTHON_WHEELS %s _INSTALL_PYTHON_WHEELS %s\n' '$(image)' '$($(image)_DEPENDS)' '$($(image)_INSTALL_DEBS)' '$($(image)_PYTHON_WHEELS)' '$($(image)_INSTALL_PYTHON_WHEELS)';)
	@printf 'OCS_DEBUG_DOCKER_PACKAGE_CLOSURE\n'; $(foreach image,$(OCS_INSTALL_DOCKER_DBG_IMAGES),printf '%s _DBG_DEPENDS %s\n' '$(image)' '$($(image)_DBG_DEPENDS)';)
	@printf 'SONIC_ONE_IMAGE_DOCKERS\n'; $(foreach v,$(sonic-ocs-kvm.bin_DOCKERS),printf '%s\n' '$(v)';)
	@printf 'SONIC_ONE_IMAGE_INSTALLS\n'; $(foreach v,$(sonic-ocs-kvm.bin_INSTALLS),printf '%s\n' '$(v)';)
	@printf 'SONIC_ONE_IMAGE_LAZY_INSTALLS\n'; $(foreach v,$(sonic-ocs-kvm.bin_LAZY_INSTALLS),printf '%s\n' '$(v)';)
	@printf 'SONIC_ONE_IMAGE_LAZY_BUILD_INSTALLS\n'; $(foreach v,$(sonic-ocs-kvm.bin_LAZY_BUILD_INSTALLS),printf '%s\n' '$(v)';)
	@printf 'SONIC_KVM_IMAGE_DOCKERS\n'; $(foreach v,$(sonic-ocs-kvm.img.gz_DOCKERS),printf '%s\n' '$(v)';)
	@printf 'SONIC_KVM_IMAGE_INSTALLS\n'; $(foreach v,$(sonic-ocs-kvm.img.gz_INSTALLS),printf '%s\n' '$(v)';)
	@printf 'SONIC_KVM_IMAGE_LAZY_INSTALLS\n'; $(foreach v,$(sonic-ocs-kvm.img.gz_LAZY_INSTALLS),printf '%s\n' '$(v)';)
	@printf 'SONIC_KVM_IMAGE_LAZY_BUILD_INSTALLS\n'; $(foreach v,$(sonic-ocs-kvm.img.gz_LAZY_BUILD_INSTALLS),printf '%s\n' '$(v)';)
	@printf 'SONIC_RAW_IMAGE_DOCKERS\n'; $(foreach v,$(sonic-ocs-kvm.raw_DOCKERS),printf '%s\n' '$(v)';)
	@printf 'SONIC_RAW_IMAGE_INSTALLS\n'; $(foreach v,$(sonic-ocs-kvm.raw_INSTALLS),printf '%s\n' '$(v)';)
	@printf 'SONIC_RAW_IMAGE_LAZY_INSTALLS\n'; $(foreach v,$(sonic-ocs-kvm.raw_LAZY_INSTALLS),printf '%s\n' '$(v)';)
	@printf 'SONIC_RAW_IMAGE_LAZY_BUILD_INSTALLS\n'; $(foreach v,$(sonic-ocs-kvm.raw_LAZY_BUILD_INSTALLS),printf '%s\n' '$(v)';)
EOF

{
    echo "Captured: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
    echo "Revision: $(git rev-parse HEAD)"
    echo "Branch: $(git branch --show-current)"
    echo "Architecture: $(uname -m)"
    echo "Kernel: $(uname -r)"
    echo "Platform: ocs-kvm"
    echo "Build environment flags: NOBOOKWORM=1 BLDENV=trixie PLATFORM_ARCH=amd64"
    echo
    echo "[NORMAL]"
    make -f slave.mk -f "$TMP_MAKE" print-ocs-baseline \
        PLATFORM=ocs-kvm PLATFORM_ARCH=amd64 BLDENV=trixie NOBOOKWORM=1
    echo "[DEBUG]"
    make -f slave.mk -f "$TMP_MAKE" print-ocs-baseline \
        PLATFORM=ocs-kvm PLATFORM_ARCH=amd64 BLDENV=trixie NOBOOKWORM=1 INSTALL_DEBUG_TOOLS=y
} >"$OUT"

echo "Wrote OCS baseline to $OUT"

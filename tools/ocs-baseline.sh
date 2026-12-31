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
	@printf 'INCLUDE_LLDP=%s\n' '$(INCLUDE_LLDP)'
	@printf 'INCLUDE_MACSEC=%s\n' '$(INCLUDE_MACSEC)'
	@printf 'INCLUDE_MUX=%s\n' '$(INCLUDE_MUX)'
	@printf 'INCLUDE_NAT=%s\n' '$(INCLUDE_NAT)'
	@printf 'INCLUDE_SFLOW=%s\n' '$(INCLUDE_SFLOW)'
	@printf 'INCLUDE_TEAMD=%s\n' '$(INCLUDE_TEAMD)'
	@printf 'INCLUDE_ROUTER_ADVERTISER=%s\n' '$(INCLUDE_ROUTER_ADVERTISER)'
	@printf 'INCLUDE_DHCP_RELAY=%s\n' '$(INCLUDE_DHCP_RELAY)'
	@printf 'INCLUDE_DHCP_SERVER=%s\n' '$(INCLUDE_DHCP_SERVER)'
	@printf 'SONIC_DOCKER_IMAGES\n'; $(foreach v,$(SONIC_DOCKER_IMAGES),printf '%s\n' '$(v)';)
	@printf 'SONIC_INSTALL_DOCKER_IMAGES\n'; $(foreach v,$(SONIC_INSTALL_DOCKER_IMAGES),printf '%s\n' '$(v)';)
	@printf 'SONIC_INSTALL_DOCKER_DBG_IMAGES\n'; $(foreach v,$(SONIC_INSTALL_DOCKER_DBG_IMAGES),printf '%s\n' '$(v)';)
	@printf 'SONIC_MAKE_DEBS\n'; $(foreach v,$(SONIC_MAKE_DEBS),printf '%s\n' '$(v)';)
	@printf 'SONIC_DPKG_DEBS\n'; $(foreach v,$(SONIC_DPKG_DEBS),printf '%s\n' '$(v)';)
	@printf 'SONIC_PYTHON_WHEELS\n'; $(foreach v,$(SONIC_PYTHON_WHEELS),printf '%s\n' '$(v)';)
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

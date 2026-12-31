# sonic ocs-kvm raw image installer

SONIC_RAW_IMAGE = sonic-ocs-kvm.raw
$(SONIC_RAW_IMAGE)_MACHINE = ocs-kvm
$(SONIC_RAW_IMAGE)_IMAGE_TYPE = raw
$(SONIC_RAW_IMAGE)_INSTALLS += $(SYSTEMD_SONIC_GENERATOR)
# Match the OCS runtime allowlist. The raw image currently keeps normal Docker
# images even when INSTALL_DEBUG_TOOLS=y, matching its pre-OCS-02 behavior.
$(SONIC_RAW_IMAGE)_DOCKERS = $(OCS_INSTALL_DOCKER_IMAGES)
SONIC_INSTALLERS += $(SONIC_RAW_IMAGE)

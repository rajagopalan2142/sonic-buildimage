# OCS image runtime allowlist. Keep this platform-scoped so the OCS images do
# not inherit packet-switch services from the global SONIC_INSTALL_* lists.
OCS_INSTALL_DOCKER_IMAGES = $(DOCKER_DATABASE) \
                            $(DOCKER_EVENTD) \
                            $(DOCKER_GNMI_SIDECAR) \
                            $(DOCKER_GNMI_WATCHDOG) \
                            $(DOCKER_GNMI) \
                            $(DOCKER_ORCHAGENT) \
                            $(DOCKER_OTEL) \
                            $(DOCKER_PLATFORM_MONITOR) \
                            $(DOCKER_SNMP) \
                            $(DOCKER_MGMT_FRAMEWORK) \
                            $(DOCKER_SYSMGR) \
                            $(DOCKER_SYNCD_BASE)

OCS_INSTALL_DOCKER_DBG_IMAGES = $(DOCKER_DATABASE_DBG) \
                                $(DOCKER_EVENTD_DBG) \
                                $(DOCKER_GNMI_SIDECAR_DBG) \
                                $(DOCKER_GNMI_WATCHDOG_DBG) \
                                $(DOCKER_GNMI_DBG) \
                                $(DOCKER_ORCHAGENT_DBG) \
                                $(DOCKER_OTEL_DBG) \
                                $(DOCKER_PLATFORM_MONITOR_DBG) \
                                $(DOCKER_SNMP_DBG) \
                                $(DOCKER_MGMT_FRAMEWORK_DBG) \
                                $(DOCKER_SYSMGR_DBG) \
                                $(DOCKER_SYNCD_BASE_DBG)

# The shared PMON image includes stormond for Ethernet storm-control
# monitoring. OCS keeps the platform HAL daemons but not that packet service.
$(DOCKER_PLATFORM_MONITOR)_DEPENDS := $(filter-out $(SONIC_STORMOND_RS),$($(DOCKER_PLATFORM_MONITOR)_DEPENDS))
$(DOCKER_PLATFORM_MONITOR)_DBG_DEPENDS := $(filter-out $(SONIC_STORMOND_RS_DBG),$($(DOCKER_PLATFORM_MONITOR)_DBG_DEPENDS))
$(DOCKER_PLATFORM_MONITOR)_PYTHON_WHEELS := $(filter-out $(SONIC_STORMOND_PY3),$($(DOCKER_PLATFORM_MONITOR)_PYTHON_WHEELS))

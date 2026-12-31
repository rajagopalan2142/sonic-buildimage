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

# Exclude packet-switch service packages and feature defaults from OCS images.
# Keep the shared recipes available to other platforms.
DISABLED_PACKAGES_LOCAL = $(DOCKER_BMP_WATCHDOG) $(DOCKER_BMP) \
                          $(DOCKER_DASH_HA) $(DOCKER_DHCP_RELAY) \
                          $(DOCKER_DHCP_SERVER) $(DOCKER_FPM_FRR) \
                          $(DOCKER_HFT) $(DOCKER_ICCPD) $(DOCKER_LLDP) \
                          $(DOCKER_MACSEC) $(DOCKER_MUX) $(DOCKER_NAT) \
                          $(DOCKER_P4RT) $(DOCKER_RESTAPI) \
                          $(DOCKER_RESTAPI_SIDECAR) $(DOCKER_RESTAPI_WATCHDOG) \
                          $(DOCKER_ROUTER_ADVERTISER) $(DOCKER_SFLOW) \
                          $(DOCKER_STP) $(DOCKER_TEAMD)

DISABLED_PACKAGES_DBG_LOCAL = $(DOCKER_BMP_WATCHDOG_DBG) $(DOCKER_BMP_DBG) \
                              $(DOCKER_DASH_HA_DBG) $(DOCKER_DHCP_RELAY_DBG) \
                              $(DOCKER_DHCP_SERVER_DBG) $(DOCKER_FPM_FRR_DBG) \
                              $(DOCKER_HFT_DBG) $(DOCKER_ICCPD_DBG) \
                              $(DOCKER_LLDP_DBG) $(DOCKER_MACSEC_DBG) \
                              $(DOCKER_MUX_DBG) $(DOCKER_NAT_DBG) \
                              $(DOCKER_P4RT_DBG) $(DOCKER_RESTAPI_DBG) \
                              $(DOCKER_RESTAPI_SIDECAR_DBG) \
                              $(DOCKER_RESTAPI_WATCHDOG_DBG) \
                              $(DOCKER_ROUTER_ADVERTISER_DBG) $(DOCKER_SFLOW_DBG) \
                              $(DOCKER_STP_DBG) $(DOCKER_TEAMD_DBG)

DISABLED_FEATURE_FLAGS = INCLUDE_DASH_HA INCLUDE_DHCP_RELAY \
                         INCLUDE_DHCP_SERVER INCLUDE_HFT INCLUDE_ICCPD \
                         INCLUDE_LLDP INCLUDE_MACSEC INCLUDE_MUX INCLUDE_NAT \
                         INCLUDE_P4RT INCLUDE_ROUTER_ADVERTISER INCLUDE_SFLOW \
                         INCLUDE_STP INCLUDE_SYSTEM_BMP INCLUDE_TEAMD \
                         INCLUDE_REDFISH INCLUDE_RESTAPI

SONIC_PACKAGES_LOCAL := $(filter-out $(DISABLED_PACKAGES_LOCAL) \
                                      $(DISABLED_PACKAGES_DBG_LOCAL),\
                           $(SONIC_PACKAGES_LOCAL))
$(foreach feature, $(DISABLED_FEATURE_FLAGS), $(eval override $(feature)=n))

# OCS has no packet-routing service; keep BGP down if stale config mentions it.
override SHUTDOWN_BGP_ON_START = y
override ENABLE_PFCWD_ON_START = n

# The shared PMON image includes stormond for Ethernet storm-control
# monitoring. OCS keeps the platform HAL daemons but not that packet service.
$(DOCKER_PLATFORM_MONITOR)_DEPENDS := $(filter-out $(SONIC_STORMOND_RS),$($(DOCKER_PLATFORM_MONITOR)_DEPENDS))
$(DOCKER_PLATFORM_MONITOR)_DBG_DEPENDS := $(filter-out $(SONIC_STORMOND_RS_DBG),$($(DOCKER_PLATFORM_MONITOR)_DBG_DEPENDS))
$(DOCKER_PLATFORM_MONITOR)_PYTHON_WHEELS := $(filter-out $(SONIC_STORMOND_PY3),$($(DOCKER_PLATFORM_MONITOR)_PYTHON_WHEELS))

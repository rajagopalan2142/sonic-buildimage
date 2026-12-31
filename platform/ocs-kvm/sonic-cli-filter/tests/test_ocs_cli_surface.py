import json
from pathlib import Path
import sys
import unittest
from unittest.mock import patch

import click

FILTER_DIR = Path(__file__).resolve().parents[1]
BUILDIMAGE_ROOT = FILTER_DIR.parents[2]
sys.path.insert(0, str(FILTER_DIR))

import sonic_cli_filter


DEVICE_DIR = BUILDIMAGE_ROOT / "device/virtual/x86_64-ocs-kvm_x86_64-r0"
YANG_DIR = BUILDIMAGE_ROOT / "src/sonic-yang-models"


def make_group(name, command_names):
    if isinstance(command_names, dict):
        commands = command_names
    else:
        commands = {
            command: click.Command(command)
            for command in command_names
        }
    return click.Group(
        name=name,
        commands=commands,
    )


class OcsCliSurfaceTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.blacklist = json.loads((DEVICE_DIR / "cli_unwanted.json").read_text())

    def filtered_group(self, cli_type, command_names):
        group = make_group(cli_type, command_names)
        with patch.object(sonic_cli_filter, "_get_config", return_value=self.blacklist):
            sonic_cli_filter.filter_commands(cli_type, group)
        return group

    def command_names(self, group):
        return group.list_commands(click.Context(group))

    def test_packet_switch_commands_are_hidden(self):
        required_blocked = {
            "show": {
                "acl",
                "bgp-globals-af-aggregate-addr",
                "bmp",
                "buffer",
                "dhcp_relay",
                "dhcp_server",
                "macsec",
                "muxcable",
                "nat",
                "p4-table",
                "portchannel",
                "sflow",
                "spanning-tree",
                "teamd",
                "vlan",
                "vrrp",
                "vrrp6",
            },
            "config": {
                "acl",
                "bgp",
                "bmp",
                "dhcp_relay",
                "dhcp_server",
                "macsec",
                "nat",
                "p4rt",
                "portchannel",
                "qos",
                "route",
                "sflow",
                "spanning-tree",
                "teamd",
                "vlan",
                "vrrp",
                "vrrp6",
            },
            "clear": {"nat", "spanning-tree"},
        }
        for cli_type, blocked_commands in required_blocked.items():
            with self.subTest(cli_type=cli_type):
                self.assertTrue(blocked_commands <= set(self.blacklist[cli_type]))
                group = self.filtered_group(
                    cli_type, blocked_commands | {"platform", "version"}
                )
                visible = set(self.command_names(group))
                context = click.Context(group)
                for command in blocked_commands:
                    self.assertNotIn(command, visible)
                    self.assertIsNone(group.get_command(context, command))
                self.assertIn("platform", visible)
                self.assertIsNotNone(group.get_command(context, "platform"))

    def test_show_interface_and_management_commands_remain_visible(self):
        group = self.filtered_group(
            "show", {"interfaces", "platform", "version", "vlan", "acl"}
        )
        visible = set(self.command_names(group))
        self.assertTrue({"interfaces", "platform", "version"} <= visible)
        self.assertTrue({"vlan", "acl"}.isdisjoint(visible))

    def test_management_configuration_commands_remain_visible(self):
        group = self.filtered_group(
            "config", {"interface", "hostname", "portchannel", "vlan"}
        )
        visible = set(self.command_names(group))
        self.assertTrue({"interface", "hostname"} <= visible)
        self.assertTrue({"portchannel", "vlan"}.isdisjoint(visible))

    def test_nested_packet_routing_commands_are_hidden(self):
        group = make_group(
            "show",
            {
                "ip": make_group("ip", {"bgp", "route", "interface"}),
                "ipv6": make_group("ipv6", {"bgp", "route", "interface"}),
            },
        )
        with patch.object(sonic_cli_filter, "_get_config", return_value=self.blacklist):
            sonic_cli_filter.filter_commands("show", group)

        context = click.Context(group)
        for parent in ("ip", "ipv6"):
            nested_group = group.get_command(context, parent)
            nested_visible = set(self.command_names(nested_group))
            self.assertTrue({"bgp", "route"}.isdisjoint(nested_visible))
            self.assertIn("interface", nested_visible)

    def test_ocs_yang_configuration_and_state_models_remain_packaged(self):
        setup_text = (YANG_DIR / "setup.py").read_text()
        config_model = (YANG_DIR / "yang-models/sonic-ocs.yang").read_text()
        state_model = (YANG_DIR / "yang-models/sonic-ocs-states.yang").read_text()

        self.assertIn("'sonic-ocs.yang'", setup_text)
        self.assertIn("'sonic-ocs-states.yang'", setup_text)
        self.assertIn("container OCS_PORT", config_model)
        self.assertIn("list OCS_PORT_LIST", config_model)
        self.assertIn("container OCS_CROSS_CONNECT", config_model)
        self.assertIn("list OCS_CROSS_CONNECT_LIST", config_model)
        self.assertIn("container OCS_PORT", state_model)
        self.assertIn("list OCS_PORT_LIST", state_model)
        self.assertIn("container OCS_CROSS_CONNECT", state_model)
        self.assertIn("list OCS_CROSS_CONNECT_LIST", state_model)
        self.assertIn("container OCS_CROSS_CONNECT_PHYSICAL_PATH", state_model)
        self.assertIn("config false;", state_model)


if __name__ == "__main__":
    unittest.main()

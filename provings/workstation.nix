# Proving: workstation cogitator
# Boots a VM with stc.cogitator.workstation enabled and asserts the profile wires
# its three concerns together: the hardening socle (kernel/network/module
# blacklist), YubiKey support, and the selected desktop environment.
#
# Scope note — this proving asserts *wiring*, not the graphical session. Plasma is
# heavy to bring up in a VM; we only wait for multi-user.target and check that the
# display-manager unit exists, without requiring a running graphical login.
# Filesystem mount hardening is not asserted (the qemu-vm module replaces
# `fileSystems`; see the hardening proving for the rationale).
#
# The `external` node covers `desktop = "external"`: same socle, and nothing of
# a desktop coming from STC.
{self}: {
  name = "workstation";

  nodes.machine = {
    imports = [self.nixosModules.cogitator-workstation];
    stc.cogitator.workstation.enable = true;
  };

  nodes.external = {
    imports = [self.nixosModules.cogitator-workstation];
    stc.cogitator.workstation = {
      enable = true;
      desktop = "external";
    };
  };

  testScript = ''
    start_all()
    machine.wait_for_unit("multi-user.target")
    external.wait_for_unit("multi-user.target")

    for node in (machine, external):
        with subtest(f"{node.name}: hardening socle active"):
            assert node.succeed("sysctl -n kernel.kptr_restrict").strip() == "2"
            assert node.succeed("sysctl -n net.core.bpf_jit_harden").strip() == "2"
            # module blacklist wired (modprobe canonicalises hyphens to underscores)
            modprobe_config = node.succeed("modprobe --showconfig").replace("-", "_")
            assert "blacklist firewire_core" in modprobe_config
            assert "blacklist dccp" in modprobe_config

        with subtest(f"{node.name}: yubikey system support"):
            node.succeed("systemctl cat pcscd.service")

    with subtest("plasma: desktop environment wired"):
        machine.succeed("systemctl cat display-manager.service")
        machine.succeed("test -x /run/current-system/sw/bin/plasmashell")
        machine.succeed("test -e /etc/systemd/user/pipewire.service")

    with subtest("external: no desktop from STC"):
        external.fail("systemctl is-enabled display-manager.service")
        external.fail("test -e /run/current-system/sw/bin/plasmashell")
        external.fail("test -e /etc/systemd/user/pipewire.service")
  '';
}

# Proving: YubiKey user relic (Home Manager)
# Restarts ssh-agent under a running yubikey-touch-detector and asserts the
# agent still answers once the detector has come back, then restarts gpg-agent
# and asserts the detector's GPG proxy still answers. A second node does the
# same on a home where gpg-agent is the SSH agent. No YubiKey is emulated:
# what is proven is the wiring between the user units, not touch detection.
#
# Why the two units have to move together (issue #150). When the detector finds
# a card-backed GPG key, it proxies the SSH agent: it renames the agent's socket
# to `<socket>.original` and listens on the public path itself (detector/ssh.go,
# 1.15.0). Restart the agent alone and the new one binds the public path again,
# leaving a dead `.original` behind. The next detector start trusts that file
# ("assuming it's the correct one"), removes the live socket, and proxies to
# nothing: `ssh-add -l` fails with "communication with agent failed". Measured
# here before the relic tied the detector to ssh-agent.service.
#
# The GnuPG agent is proxied too, and needs no such tie (issue #159). That proxy
# (detector/gpg_linux.go) moves the agent's socket to
# `S.gpg-agent.yubikey-touch-detector` and checks every second, and on every
# failed dial to it, that the pair is still sound; if not it sets the proxy up
# again, telling a live socket from a dead one by connecting to it instead of
# trusting the file. The last subtests restart the agent both ways a home can
# and expect the proxy to answer again with the detector's PID unchanged.
#
# With `services.gpg-agent.enableSshSupport`, the SSH agent is gpg-agent and the
# one-shot SSH proxy sits on `S.gpg-agent.ssh` (issue #161, node `gpgssh`). The
# socket belongs to systemd (gpg-agent-ssh.socket), so killing the agent leaves
# the moved socket listening and the proxy sound. Restarting the socket units
# does not: systemd binds a new socket over the proxy's path and closes the one
# behind `.original`. SSH then bypasses the detector, and after the detector's
# next start `ssh-add -l` fails as in #150. Measured here before the relic tied
# the detector to gpg-agent-ssh.socket.
#
# The relic is not wired into any cogitator, so this proving imports it alone.
#
# Bench concessions, none of them a claim of the relic:
#   - `services.ssh-agent`, `programs.gpg` and `services.gpg-agent` are the
#     consumer's side of the scenario. Without gnupg the detector never reaches
#     its SSH watcher (measured: `gpgconf` not found, no proxy socket).
#   - the stub key file: the detector only starts its GPG and SSH watchers when
#     a file under private-keys-v1.d contains "shadowed-private-key", which is
#     how GnuPG marks a key that lives on a card.
#   - lingering: user units need a user manager, and nobody logs in.
#   - the detector is started by hand: it is WantedBy graphical-session.target,
#     and the VM has no graphical session.
{
  self,
  inputs,
}: {
  name = "yubikey";

  nodes.machine = {
    imports = [inputs.home-manager.nixosModules.home-manager];

    users.users.proving = {
      isNormalUser = true;
      uid = 1000;
      home = "/home/proving";
      linger = true;
    };

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;

      users.proving = {
        imports = [self.homeModules.relics-yubikey-user];
        stc.relics.yubikey.enable = true;
        services.ssh-agent.enable = true;
        programs.gpg.enable = true;
        services.gpg-agent.enable = true;
        home.stateVersion = "25.11";
      };
    };
  };

  # Same bench, with gpg-agent as the SSH agent instead of ssh-agent.
  nodes.gpgssh = {
    imports = [inputs.home-manager.nixosModules.home-manager];

    users.users.proving = {
      isNormalUser = true;
      uid = 1000;
      home = "/home/proving";
      linger = true;
    };

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;

      users.proving = {
        imports = [self.homeModules.relics-yubikey-user];
        stc.relics.yubikey.enable = true;
        programs.gpg.enable = true;
        services.gpg-agent = {
          enable = true;
          enableSshSupport = true;
        };
        home.stateVersion = "25.11";
      };
    };
  };

  testScript = ''
    RUNTIME = "/run/user/1000"
    SOCK = f"{RUNTIME}/ssh-agent"

    def as_user(cmd):
        """Shell command line that runs cmd as the test user, on their user bus."""
        return f"su - proving -c 'export XDG_RUNTIME_DIR={RUNTIME}; {cmd}'"

    LIST_KEYS = as_user(f"SSH_AUTH_SOCK={SOCK} timeout 10 ssh-add -l 2>&1")

    def agent_answers():
        # An empty agent answers "no identities" and exits 1, which is also the
        # exit status of a failed connection: read the message, not the status.
        # `|| true`: the driver runs commands under pipefail.
        machine.wait_until_succeeds(
            f"({LIST_KEYS} || true) | grep -q 'has no identities'", timeout=30
        )

    def inode():
        return machine.succeed(f"stat -c %i {SOCK}").strip()

    machine.wait_for_unit("multi-user.target")
    machine.wait_for_unit("home-manager-proving.service")
    machine.wait_for_unit("user@1000.service")

    with subtest("the detector proxies the SSH agent"):
        machine.succeed(as_user(
            "install -d -m 700 ~/.gnupg ~/.gnupg/private-keys-v1.d"
            " && echo shadowed-private-key > ~/.gnupg/private-keys-v1.d/stub.key"
        ))
        machine.succeed(as_user("systemctl --user start ssh-agent.service"))
        machine.succeed(as_user("systemctl --user start yubikey-touch-detector.service"))
        # Without the proxy in place there is nothing to prove below.
        machine.wait_until_succeeds(f"test -S {SOCK}.original", timeout=30)
        agent_answers()

    with subtest("the detector accepts the flags the relic gives it"):
        # A flag the binary rejects makes it print its usage and exit 2; one it
        # only tolerates earns a deprecation warning at every start (the old
        # `-libnotify` did, on 1.15.0). Both are read from the unit's own
        # journal, once the proxy socket above shows it got past flag parsing.
        machine.succeed(as_user("systemctl --user is-active yubikey-touch-detector.service"))
        machine.succeed("journalctl --sync")
        journal = machine.succeed(
            "journalctl --no-pager -o cat _SYSTEMD_USER_UNIT=yubikey-touch-detector.service"
        )
        for complaint in ("flag provided but not defined", "deprecated"):
            assert complaint not in journal, f"detector complains about its flags: {journal!r}"

    with subtest("restarting ssh-agent takes the detector along"):
        detector = "systemctl --user show -p MainPID --value yubikey-touch-detector.service"
        before = machine.succeed(as_user(detector)).strip()
        machine.succeed(as_user("systemctl --user restart ssh-agent.service"))
        after = machine.succeed(as_user(detector)).strip()
        assert after not in ("0", before), f"detector was not restarted: {before} -> {after}"
        machine.succeed(as_user(
            "systemctl --user is-active ssh-agent.service yubikey-touch-detector.service"
        ))
        agent_answers()

    with subtest("the agent still answers after the detector's next start"):
        # What the next login does. The detector replaces the public socket
        # every time it starts, so a new inode means it has taken over.
        old = inode()
        machine.succeed(as_user("systemctl --user restart yubikey-touch-detector.service"))
        machine.wait_until_succeeds(f"test \"$(stat -c %i {SOCK})\" != {old}", timeout=30)
        out = machine.execute(LIST_KEYS)[1]
        assert "has no identities" in out, f"ssh-add -l: {out!r}"

    GPG_SOCK = f"{RUNTIME}/gnupg/S.gpg-agent"
    GPG_BACKEND = f"{GPG_SOCK}.yubikey-touch-detector"

    def agent_pid(sock):
        """Shell command line printing the PID of the gpg-agent behind sock."""
        return as_user(
            f"timeout 10 gpg-connect-agent --no-autostart -S {sock} \"GETINFO pid\" /bye"
        ) + " | sed -n 's/^D //p'"

    def gpg_proxied():
        # The agent answers on the public path and on the path the detector
        # moved it to, and the two are different sockets: only a proxy listening
        # on the public path gives that. Returns the agent's PID.
        machine.wait_until_succeeds(
            f"test -S {GPG_SOCK} -a -S {GPG_BACKEND}"
            f" && test \"$(stat -c %i {GPG_SOCK})\" != \"$(stat -c %i {GPG_BACKEND})\""
            f" && test -n \"$({agent_pid(GPG_BACKEND)})\""
            f" && test \"$({agent_pid(GPG_SOCK)})\" = \"$({agent_pid(GPG_BACKEND)})\"",
            timeout=30,
        )
        return machine.succeed(agent_pid(GPG_SOCK)).strip()

    with subtest("the detector proxies the GPG agent"):
        machine.succeed(as_user("systemctl --user is-active gpg-agent.socket"))
        gpg_proxied()

    # `systemctl --user restart gpg-agent.service` is not in the list: Home
    # Manager's unit sets RefuseManualStart=, and systemd refuses it (measured).
    for how, restart in (
        ("gpgconf", "gpgconf --kill gpg-agent"),
        ("its socket unit", "systemctl --user restart gpg-agent.socket"),
    ):
        with subtest(f"the GPG proxy answers after gpg-agent is restarted through {how}"):
            agent_before = gpg_proxied()
            detector_before = machine.succeed(as_user(detector)).strip()
            machine.succeed(as_user(restart))
            agent_after = gpg_proxied()
            assert agent_after != agent_before, f"gpg-agent was not restarted: {agent_before}"
            # The detector repaired its proxy itself: nothing restarted it.
            detector_after = machine.succeed(as_user(detector)).strip()
            assert detector_after == detector_before, (
                f"detector was restarted: {detector_before} -> {detector_after}"
            )

    # Second node: gpg-agent is the SSH agent. SSH_AUTH_SOCK is not passed: the
    # detector has to find S.gpg-agent.ssh the way it does in a real session.
    GPG_SSH = f"{RUNTIME}/gnupg/S.gpg-agent.ssh"
    gpg_agent = "systemctl --user show -p MainPID --value gpg-agent.service"

    def ssh_answers(sock):
        """Shell command line succeeding when an empty SSH agent answers on sock."""
        return (
            "(" + as_user(f"SSH_AUTH_SOCK={sock} timeout 10 ssh-add -l 2>&1") + " || true)"
            " | grep -q 'has no identities'"
        )

    def ssh_proxied():
        # The agent answers on the public path and on the path the detector
        # moved it to, and the two are different sockets.
        gpgssh.wait_until_succeeds(
            f"test -S {GPG_SSH} -a -S {GPG_SSH}.original"
            f" && test \"$(stat -c %i {GPG_SSH})\" != \"$(stat -c %i {GPG_SSH}.original)\""
            f" && {ssh_answers(GPG_SSH)} && {ssh_answers(GPG_SSH + '.original')}",
            timeout=30,
        )

    gpgssh.wait_for_unit("multi-user.target")
    gpgssh.wait_for_unit("home-manager-proving.service")
    gpgssh.wait_for_unit("user@1000.service")

    with subtest("the detector proxies gpg-agent's SSH socket"):
        gpgssh.succeed(as_user(
            "install -d -m 700 ~/.gnupg ~/.gnupg/private-keys-v1.d"
            " && echo shadowed-private-key > ~/.gnupg/private-keys-v1.d/stub.key"
        ))
        gpgssh.succeed(as_user("systemctl --user is-active gpg-agent-ssh.socket"))
        gpgssh.fail(as_user("systemctl --user cat ssh-agent.service"))
        gpgssh.succeed(as_user("systemctl --user start yubikey-touch-detector.service"))
        ssh_proxied()

    with subtest("the SSH proxy answers after gpg-agent is restarted through gpgconf"):
        # systemd owns the socket behind `.original`: it outlives the agent, and
        # the next connection through the proxy starts a new one.
        agent_before = gpgssh.succeed(as_user(gpg_agent)).strip()
        detector_before = gpgssh.succeed(as_user(detector)).strip()
        gpgssh.succeed(as_user("gpgconf --kill gpg-agent"))
        ssh_proxied()
        agent_after = gpgssh.succeed(as_user(gpg_agent)).strip()
        assert agent_after not in ("0", agent_before), (
            f"gpg-agent was not restarted: {agent_before} -> {agent_after}"
        )
        detector_after = gpgssh.succeed(as_user(detector)).strip()
        assert detector_after == detector_before, (
            f"detector was restarted: {detector_before} -> {detector_after}"
        )

    with subtest("restarting gpg-agent's sockets takes the detector along"):
        # Both sockets in one call: gpg-agent-ssh.socket alone cannot be
        # restarted while the agent runs (systemd: "Socket service
        # gpg-agent.service already active, refusing"), and the detector's GPG
        # watcher keeps the agent running. Restarting gpg-agent.socket stops it.
        before = gpgssh.succeed(as_user(detector)).strip()
        gpgssh.succeed(as_user("systemctl --user restart gpg-agent.socket gpg-agent-ssh.socket"))
        after = gpgssh.succeed(as_user(detector)).strip()
        assert after not in ("0", before), f"detector was not restarted: {before} -> {after}"
        gpgssh.succeed(as_user(
            "systemctl --user is-active gpg-agent-ssh.socket yubikey-touch-detector.service"
        ))
        ssh_proxied()

    with subtest("gpg-agent still answers SSH after the detector's next start"):
        old = gpgssh.succeed(f"stat -c %i {GPG_SSH}").strip()
        gpgssh.succeed(as_user("systemctl --user restart yubikey-touch-detector.service"))
        gpgssh.wait_until_succeeds(f"test \"$(stat -c %i {GPG_SSH})\" != {old}", timeout=30)
        ssh_proxied()
  '';
}

# Relic: YubiKey user tools (Home Manager)
# Installs the YubiKey management suite and runs yubikey-touch-detector as a
# user service. The detector fires a libnotify notification whenever the key
# waits for a physical touch (GPG signing, FIDO2 assertion, etc.).
# Also installs age-plugin-yubikey and makes scdaemon share the card via pcscd.
# Requires the system relic (relics-yubikey-system) on the NixOS side.
{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.stc.relics.yubikey;

  # The unit behind the SSH socket when gpg-agent is the SSH agent.
  gpgAgent = config.services.gpg-agent;
  gpgSshSocket =
    lib.optional (gpgAgent.enable && gpgAgent.enableSshSupport) "gpg-agent-ssh.socket";
in {
  imports = [
    (lib.mkRenamedOptionModule ["stc" "yubikey" "enable"] ["stc" "relics" "yubikey" "enable"])
  ];

  options.stc.relics.yubikey = {
    enable = lib.mkEnableOption "YubiKey user tools (manager, touch detector, OATH app)";
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      age-plugin-yubikey # age identities in a PIV slot (sops, rage)
      libfido2 # FIDO2/WebAuthn library and CLI tools
      yubikey-manager # ykman — configure slots, FIDO2, PIV, OpenPGP
      yubikey-touch-detector # notifies when the key waits for a touch
      yubioath-flutter # GUI for TOTP/HOTP (Yubico Authenticator)
    ];

    # By default scdaemon claims the CCID interface for itself, so PIV tools
    # (ykman, age-plugin-yubikey) fail with "Failed to connect to YubiKey"
    # until it is killed. Going through pcscd in shared mode lets gpg and PIV
    # use the card side by side. Needs pcscd, from the system relic.
    # Only takes effect where programs.gpg is enabled.
    programs.gpg.scdaemonSettings = {
      disable-ccid = lib.mkDefault true;
      pcsc-shared = lib.mkDefault true;
    };

    # Runs as a user service bound to the graphical session lifetime.
    # Sends a libnotify notification on touch-required operations.
    #
    # Also tied to ssh-agent.service. With a card-backed GPG key present, the
    # detector proxies the SSH agent: it renames the agent's socket to
    # `<socket>.original` and listens on the public path itself. An agent
    # restarted on its own leaves that pair inconsistent, and `ssh-add -l` ends
    # up talking to nothing. PartOf= propagates a stop or restart of the agent
    # to the detector; After= makes the detector stop first (it puts the socket
    # back) and start last (it takes the new one). Neither pulls the agent in,
    # and both are inert on a home that has no ssh-agent.service.
    #
    # Where gpg-agent is the SSH agent (services.gpg-agent.enableSshSupport),
    # the proxied socket is S.gpg-agent.ssh and systemd owns it through
    # gpg-agent-ssh.socket: the same tie goes to that unit. A restarted socket
    # unit binds a new socket over the proxy's path and closes the one behind
    # `.original`. Killing the agent alone does not: the socket outlives it.
    systemd.user.services.yubikey-touch-detector = {
      Unit = {
        Description = "YubiKey touch detector";
        After = ["graphical-session.target" "ssh-agent.service"] ++ gpgSshSocket;
        PartOf = ["graphical-session.target" "ssh-agent.service"] ++ gpgSshSocket;
      };
      Service = {
        ExecStart = "${pkgs.yubikey-touch-detector}/bin/yubikey-touch-detector --notify";
      };
      Install = {
        WantedBy = ["graphical-session.target"];
      };
    };
  };
}

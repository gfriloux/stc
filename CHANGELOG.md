# Changelog

All notable changes to STC are documented here.
Releases follow [Semantic Versioning](https://semver.org/).

## [0.26.0] — 2026-12-19

### Dependencies

- **flake**: move nixpkgs, home-manager and catppuccin to 26.11 ([`3def899`](https://github.com/gfriloux/stc/commit/3def8990400e8156b52e79023adf31c79c236d92))

### Documentation

- nixos-26.11 in every flake example ([`daaa875`](https://github.com/gfriloux/stc/commit/daaa875d96ec9c86ebb9a548afcdfd6bc21ab22b))
## [0.25.0] — 2026-11-07

### Bug Fixes

- **docs**: review fixes for the generated option reference ([`6181ac0`](https://github.com/gfriloux/stc/commit/6181ac055d128d7ad892453ebf2487553949da47))
- **docs**: evaluate the option reference once per class ([`7e7b5e4`](https://github.com/gfriloux/stc/commit/7e7b5e444d8371babe01c7992c8733b14eabd7db))
- **relics**: keep docker-default loaded across an AppArmor reload ([`1ae9efa`](https://github.com/gfriloux/stc/commit/1ae9efa9400af1f8d3e19cfca3b4041d605c9c89))

### Documentation

- **relics**: heartbeat options from the generated reference ([`516776d`](https://github.com/gfriloux/stc/commit/516776da00074d665d00775ea0b1a732e7b88604))
- **relics**: option tables from the generated reference ([`d5b5bc5`](https://github.com/gfriloux/stc/commit/d5b5bc5aea311f29a592c1d965409d52efab0d21))
- **cogitator**: option tables from the generated reference ([`0922949`](https://github.com/gfriloux/stc/commit/092294950e7571b163e33572344c73e9b3910fc1))
- **reference**: AppArmor in the ANSSI-BP-028 fidelity map ([`8b56cd4`](https://github.com/gfriloux/stc/commit/8b56cd45c61d90bd84fb207b547a6c281c97c3ce))

### Features

- **docs**: generate the option reference from the modules ([`a06440d`](https://github.com/gfriloux/stc/commit/a06440dc79ab9bd3fa190fe70c65056d10d8f2ca))
- **docs**: fail when an option has no page ([`e3efe4d`](https://github.com/gfriloux/stc/commit/e3efe4d47f30458e6cee6b0ec9808500c623e3bb))
- **relics**: add hardening.apparmor, confining docker containers ([`ec8b7c6`](https://github.com/gfriloux/stc/commit/ec8b7c682afcb7b90c26cfac75a6edd53b4f1855))

### Testing

- **provings**: apparmor confines docker containers ([`f6eb003`](https://github.com/gfriloux/stc/commit/f6eb003dead022f09c2b8ec3a445e7cf7e03afdb))
## [0.24.0] — 2026-11-07

### Bug Fixes

- **ci**: run the provings once when a PR is opened with the label ([`39afd9f`](https://github.com/gfriloux/stc/commit/39afd9f7dbba26cae3b56e509df08559204fe959))
- **provings**: register the gaming proving on x86_64-linux only ([`0be5d7e`](https://github.com/gfriloux/stc/commit/0be5d7e05266516af82c6d67d6773d65aa2bca42))
- **ci**: evaluate other systems without building them ([`9aec0c6`](https://github.com/gfriloux/stc/commit/9aec0c684e17d59bcc1b341cdc231a3b59b84afb))
## [0.23.0] — 2026-11-06

### Documentation

- **provings**: describe the eval checks and the schematics gate ([`53e724a`](https://github.com/gfriloux/stc/commit/53e724a51895378cae7942c26f48e71c85119461))
- **forge**: explain the legacy ansible 2.16/2.17 exception ([`0e8e9bb`](https://github.com/gfriloux/stc/commit/0e8e9bb82188bafacd64974f8b9b597a9518d29c))
- explain the git-hooks.nix hooks and the schematic lock refresh ([`44c8149`](https://github.com/gfriloux/stc/commit/44c814998bc6d7800e27f2726579a731cac889e6))

### Features

- **BREAKING** **forge**: replace tfsec with trivy in the terraform seal and shell ([`71a7ed7`](https://github.com/gfriloux/stc/commit/71a7ed78d3c58d8f2ea98c4865b16f1522c4179b))<br>a Terraform repo that passed checks.terraform can now fail without changing. .tfsec/config.yml exclusions and .tfsec/ custom checks are ignored (move the IDs to .trivyignore), and Trivy's rules differ from tfsec's. Inline tfsec:ignore comments still work. The terraform shell no longer provides tfsec.
## [0.22.2] — 2026-11-01

### Bug Fixes

- **impermanence**: only set boot.initrd.systemd.enable while the option is live ([`56940fe`](https://github.com/gfriloux/stc/commit/56940fe915d798406941a4cd6a2d58956913d11b))
- **polkit-units**: never grant freeze/thaw now that systemd 262 lets them reach polkit ([`8870d79`](https://github.com/gfriloux/stc/commit/8870d798b2d4604177420150ae42bc62ef254e77))

### Dependencies

- **deps**: Lock file maintenance ([`e624d6f`](https://github.com/gfriloux/stc/commit/e624d6f34ceb1e2bda34a474b14cc35136bddc74))
## [0.22.1] — 2026-11-01

### Dependencies

- **deps**: Update actions/setup-node digest to 949feb2 ([`53317ea`](https://github.com/gfriloux/stc/commit/53317ea94a026a8c433c067daaf34d5791be1006))
- **deps**: Update dependency astro to v7.4.4 ([`2123748`](https://github.com/gfriloux/stc/commit/2123748f8ed602aba88dad3e6b04d8512662ba52))
- **deps**: Update dependency node to v26 ([`fba973d`](https://github.com/gfriloux/stc/commit/fba973d15c977e6ba9a7fbb89d8b24898b552c8c))
- **deps**: Update dependency @astrojs/starlight to v0.42.8 ([`61afbb3`](https://github.com/gfriloux/stc/commit/61afbb3ff797b3044cbab9142f6fec7bd9edaec1))
- **deps**: Lock file maintenance ([`fcda4d1`](https://github.com/gfriloux/stc/commit/fcda4d107b76aced1416e07a95d8139dbb5866b2))
## [0.22.0] — 2026-10-31

### Documentation

- **plans**: plan and ledger for ghostty replacing kitty (#1) ([`5eccfb0`](https://github.com/gfriloux/stc/commit/5eccfb042020293f8600d16d329910f9286673c3))
- replace kitty with ghostty across relic, cogitator and proving pages (en, fr) (#1) ([`05c1ca6`](https://github.com/gfriloux/stc/commit/05c1ca6544f629bfb2ce475f993c3744ffb1f26a))
- name the silent kitty-removal cases and the null-read break (en, fr) (#1) ([`4be7f27`](https://github.com/gfriloux/stc/commit/4be7f2743cd06f0e56eb9a06d86ad0751dad6e05))
- catch up with #86 — desktop pinentry is mkOverride 900, home-desktop has three nodes (en, fr) ([`3bddd80`](https://github.com/gfriloux/stc/commit/3bddd807bdbab6195bde4281450bdc3daa6fe870))
- /var/tmp hardening, /home guidance and R28 rows (en, fr) (#40) ([`7daa5e9`](https://github.com/gfriloux/stc/commit/7daa5e94ee1ee0136559994676b715d09587f893))
- **plans**: plan and ledger for the auditd relic (#31) ([`a54d0bb`](https://github.com/gfriloux/stc/commit/a54d0bb70a24bc2040795a19ec275320105fb8ca))
- auditd relic, baseline keys, R33/R73 rows and profile pages (en, fr) (#31) ([`693ec09`](https://github.com/gfriloux/stc/commit/693ec09ccd81315923f41ff2cf58f35a6b18b0d0))
- **plans**: plan and ledger for the firewall relic (#33) ([`38f32de`](https://github.com/gfriloux/stc/commit/38f32de61d70e17f5cd22576d5ba95e277cc79b1))
- firewall relic, port convention, phantom network.allowedTCPPorts fixed, boots recounted (en, fr) (#33) ([`7bd553c`](https://github.com/gfriloux/stc/commit/7bd553c4df86536ccc2841e997453eb26cf9adba))

### Features

- **relics-ghostty**: carry the curated Nerd Fonts behind fonts.enable (#1) ([`42f70f7`](https://github.com/gfriloux/stc/commit/42f70f7a4f0113c7380e8982c65c8979fac2a0cd))
- **BREAKING** **relics-kitty**: remove the relic, keep its options as warning-only tombstones (#1) ([`b860885`](https://github.com/gfriloux/stc/commit/b86088564b31bfa2b50f77c481f6b5ebbdde6ea2))<br>the kitty relic no longer installs kitty or the Nerd
Fonts; use stc.relics.gui.ghostty (fonts.enable) or programs.kitty.
- **BREAKING** **cogitator-desktop**: ship ghostty as the only terminal (#1) ([`cf72b2d`](https://github.com/gfriloux/stc/commit/cf72b2d545275e7df23fdaa64717e590be8763e6))<br>cogitator-desktop no longer enables kitty; the Nerd
Fonts now come with the ghostty relic.
- **relics-hardening-filesystem**: harden /var/tmp with a nosuid,nodev,noexec self-bind (#40) ([`0be7f2a`](https://github.com/gfriloux/stc/commit/0be7f2a5009c554e00f5a5405eaba5fd634beeed))
- **relics-hardening-audit**: auditd with a boot-safe baseline ruleset (#31) ([`2bcfcf8`](https://github.com/gfriloux/stc/commit/2bcfcf8e710cbeeeeecbe16b38a8bff49d2dc29f))
- **relics-hardening-firewall**: checked default-deny firewall with refused connections logged (#33) ([`ffb896b`](https://github.com/gfriloux/stc/commit/ffb896b262410210c423ef19445bd2c5fe22c8e1))

### Testing

- **provings**: home-desktop proves the ghostty fonts and the absence of kitty (#1) ([`4900a9f`](https://github.com/gfriloux/stc/commit/4900a9fc8a45e1aaf5fecec17fc057d78afcf2fe))
- **provings**: assert a leftover kitty option warns instead of failing (#1) ([`ff2ac43`](https://github.com/gfriloux/stc/commit/ff2ac4334fc6a999ef670e122a0f0dff7bddffa4))
- **provings**: sarcophagus-kvm asserts the /var/tmp mount on both boots (#40) ([`380b437`](https://github.com/gfriloux/stc/commit/380b4378f3269f0e492a21888dfe40e8129e1fbe))
- **provings**: auditd rules load at boot and record the baseline events (#31) ([`dd28aec`](https://github.com/gfriloux/stc/commit/dd28aecf1164f57c38bc07b0b888b17a0c73585b))
- **provings**: hardening refuses and logs a probe to a closed port (#33) ([`424c47c`](https://github.com/gfriloux/stc/commit/424c47c2fbc66d64a86f20430312248f986c073f))
## [0.21.0] — 2026-10-25

### Bug Fixes

- **relics-yubikey**: share the card between gpg and PIV, ship age-plugin-yubikey ([`eb38ce7`](https://github.com/gfriloux/stc/commit/eb38ce7c0dbf6056d3d53c03f5a8aaab19ab93a6))

### Documentation

- **plans**: add the v0.21.0 docker guards plan and ledger ([`6818593`](https://github.com/gfriloux/stc/commit/681859372050bf5e1950b972d8e1dd9553cf389d))
- **relics**: document the docker guards (en, fr) ([`9ab7794`](https://github.com/gfriloux/stc/commit/9ab7794bf93b85c2936f3321f3c63662a97e2d8a))
- **plans**: add the v0.21.0 heartbeat plan and ledger ([`f3bcdb8`](https://github.com/gfriloux/stc/commit/f3bcdb82e4696f3eb2c49d4f35615db25ff01313))
- **relics**: document the heartbeat relic (en, fr) ([`b635840`](https://github.com/gfriloux/stc/commit/b635840aca1b297c76d0abf92dba84251c68029d))
- **relics**: document the shared YubiKey card and age-plugin-yubikey (en, fr) ([`456a9c2`](https://github.com/gfriloux/stc/commit/456a9c210f67573e6d30d9e4b881a31d0f06224b))
- **relics**: note the one-off gpg card error after a PIV operation (en, fr) ([`f0ce5e3`](https://github.com/gfriloux/stc/commit/f0ce5e35ee01e1d130c898a208381d4ee56a4902))

### Features

- **relics-docker-guards**: warn about containers that bypass Traefik or the socket proxy ([`e974860`](https://github.com/gfriloux/stc/commit/e97486094ff349d74c41160393fa728762dfd984))
- **relics-heartbeat**: ping a URL when a named unit succeeds, and only then ([`eda33bc`](https://github.com/gfriloux/stc/commit/eda33bc3036dbdc7e77a0bdef7c010fe809a723b))

### Testing

- **provings**: prove the docker guards warn on exactly the bypasses ([`0b299af`](https://github.com/gfriloux/stc/commit/0b299af1947e9b2155f5416153a4270c69c72867))
- **provings**: prove heartbeats ping on success and stay quiet otherwise ([`f7bcf56`](https://github.com/gfriloux/stc/commit/f7bcf56f7152d0cf6d163e8f38fdf515ba6086dc))
## [0.20.0] — 2026-10-25

### Documentation

- **plans**: add the v0.20.0 state-manifest plan and ledger ([`0927d95`](https://github.com/gfriloux/stc/commit/0927d95b2d1a1c1b49b41c906364d189be9962d9))
- **reference**: document the state manifest (en, fr) ([`6e6db35`](https://github.com/gfriloux/stc/commit/6e6db352918ee34425c31a3e10fd85b24910bb1f))
- **plans**: add the v0.20.0 SMART relic plan and ledger ([`dc0b07c`](https://github.com/gfriloux/stc/commit/dc0b07cc9a9d00dabb8dd64cebec4d3ff9ccd7a3))
- **relics**: document the SMART relic (en, fr) ([`b398d3f`](https://github.com/gfriloux/stc/commit/b398d3ff13df7bdca580c601437a7e59af5f633e))
- **plans**: add the v0.20.0 polkit unit delegation plan and ledger ([`4f73260`](https://github.com/gfriloux/stc/commit/4f7326028dd5922f9fa14e0635fa7409d0596e88))
- **relics**: document the polkit unit delegation relic (en, fr) ([`d406486`](https://github.com/gfriloux/stc/commit/d4064864a5376743c0e267185f40de58b64058a9))

### Features

- **relics-state**: add stc.relics.state.paths, a descriptive manifest of relic state ([`63d1e31`](https://github.com/gfriloux/stc/commit/63d1e31ecf5908fefdab0c8608930a9a92ad8265))
- **relics**: declare the persistent state of six relics in the manifest ([`9855830`](https://github.com/gfriloux/stc/commit/98558307147606e56cb6986697a896fcd96a5956))
- **relics-smart**: add a SMART relic that hands smartd alerts to notifyCommand ([`34e562b`](https://github.com/gfriloux/stc/commit/34e562baf7086c4e6edc78ab26b6114d1b40f549))
- **relics-polkit-units**: delegate named systemd units to a group through polkit ([`4ab8549`](https://github.com/gfriloux/stc/commit/4ab8549e7114bc78c5f2bb5d39ce46b653715e39))

### Testing

- **provings**: prove the state manifest names real paths ([`02f9c49`](https://github.com/gfriloux/stc/commit/02f9c49d64fd66afc78e01f788f0f9a2eeef47a1))
- **provings**: prove smartd's own alerts reach notifyCommand ([`35c3c46`](https://github.com/gfriloux/stc/commit/35c3c4689742c81ce6a5c589beac261c8d193856))
- **provings**: prove polkit delegation grants only its group, units and verbs ([`6fb4a6f`](https://github.com/gfriloux/stc/commit/6fb4a6fdad0400a5942d0b111f3918dda4ba4e99))
## [0.19.0] — 2026-10-24

### Documentation

- **plans**: add the v0.19.0 server-survivability plan and ledger ([`e8abdaf`](https://github.com/gfriloux/stc/commit/e8abdaf9c2a4c87e9cfbe7cb3381beffe745dc83))
- **relics**: document the server-survivability relic (en, fr) ([`e30abc9`](https://github.com/gfriloux/stc/commit/e30abc9279f7c53779bc1624c7727afe21c312a5))
- **plans**: add the v0.19.0 nix-housekeeping plan and ledger ([`9be74ba`](https://github.com/gfriloux/stc/commit/9be74bae8f73789676b97380cf406dc12738c4e9))
- **relics**: document the nix-housekeeping relic (en, fr) ([`abd0538`](https://github.com/gfriloux/stc/commit/abd0538dd8386bf241ce7191941c1866699b49e0))

### Features

- **BREAKING** **relics-docker-notify**: promote the missing-healthcheck warning to an assertion ([`df311c9`](https://github.com/gfriloux/stc/commit/df311c914d0b764ad3684949e57c5f4c15cb2aac))<br>a watched container with neither
stc.lib.docker.mkHealthCheck nor labels."stc.docker/health-cmd-in-image"
now fails the build instead of emitting a warning.
- **relics-server-survivability**: add a relic that keeps a headless host recoverable ([`ed214ee`](https://github.com/gfriloux/stc/commit/ed214eef1c1032a758a14ddc969b8528b66b7c8a))
- **BREAKING** **cogitator**: enable server survivability on the four server profiles ([`d21e25c`](https://github.com/gfriloux/stc/commit/d21e25c4b355089d8591a7192f4e4fd11aa97642))<br>a server profile with
stc.relics.impermanence.onRollbackFailure = "emergency" now fails to
build; set stc.relics.serverSurvivability.panicReboot = false to keep the
stop. No known consumer sets it.
- **relics-nix-housekeeping**: add a relic that bounds the Nix store and the journal ([`0be1329`](https://github.com/gfriloux/stc/commit/0be1329bce4bab2543574709697d73756be3db1f))

### Refactoring

- **BREAKING** **cogitator**: move vm's Nix GC into the housekeeping relic and enable it on servers ([`0737627`](https://github.com/gfriloux/stc/commit/0737627819f4f3769cd8ddd186523e0b6b339428))<br>stc.cogitator.vm.nix.gc.{enable,dates,keepDays} are
renamed to stc.relics.nixHousekeeping.gc.*. The old names still work and
emit a deprecation warning; they are removed at v1.0.0.

### Testing

- **provings**: prove server survivability against a node with it off ([`6c96ccc`](https://github.com/gfriloux/stc/commit/6c96ccc7726184d457442dbd86d61ac798dbeaa5))
- **provings**: prove nix housekeeping against a node with it off ([`1b55dbd`](https://github.com/gfriloux/stc/commit/1b55dbd6badc64200688a9916de110c4ec2498f7))
## [0.18.1] — 2026-10-24

### Bug Fixes

- **zfs**: track nixpkgs' default LTS kernel instead of a stale series list ([`64e6ddc`](https://github.com/gfriloux/stc/commit/64e6ddc7d458c430b5dbea8ee7f47556d4979636))
## [0.18.0] — 2026-10-18

### Bug Fixes

- **cogitator**: let the hardening suite be taken minus a part ([`798c1d6`](https://github.com/gfriloux/stc/commit/798c1d64234f1a6ff34169338d4de955c6128c2d))
- **cogitator**: make Plasma's Pipewire relic declinable ([`81f2e4c`](https://github.com/gfriloux/stc/commit/81f2e4cb8ab91104e84adccafd2cb026539edb87))
- **cogitator**: stop the gaming profile assuming AMD graphics ([`52d417d`](https://github.com/gfriloux/stc/commit/52d417d8124a61c917281527b59adadf32600580))
- **cogitator**: let a workstation decline parts of its hardening ([`d2a3f4d`](https://github.com/gfriloux/stc/commit/d2a3f4d263c98bb3baa4a088f3e7ccdc540df0c1))
- **cogitator**: split dreadnought's structural relics from its additive ones ([`16df28a`](https://github.com/gfriloux/stc/commit/16df28ac4f4d5d0e94777e959986e898fb7c4c3f))
- **cogitator**: same split for the AWS sarcophagus ([`b5c08ed`](https://github.com/gfriloux/stc/commit/b5c08ed263a577984c8913c9712ed0ef848581f4))
- **cogitator**: same split for the KVM sarcophagus ([`e4b3770`](https://github.com/gfriloux/stc/commit/e4b377024bacfb8a6d9aa7482b665dbe22fcf72a))
- **cogitator**: stop forcing CrowdSec and the socket proxy on a docker server ([`b251627`](https://github.com/gfriloux/stc/commit/b251627caba187244110b4b4fdaee7e2bf301b6e))
- **cogitator**: make store optimisation declinable on the vm profile ([`61a0f0d`](https://github.com/gfriloux/stc/commit/61a0f0daa50ba305b5ef5ac4c7b9d2d99b4ac893))
- **cogitator**: let the desktop profile ship one terminal, not two ([`2260c97`](https://github.com/gfriloux/stc/commit/2260c9741b3d2d5f67ceabb64110ff9a2ad7421b))
- **cogitator**: make the Enginseer's settings overridable as documented ([`486d66b`](https://github.com/gfriloux/stc/commit/486d66bc963eb44d4f0a60060ca92508d432a56e))
- **relics**: demote forceImportAll and canTouchEfiVariables ([`76bcc87`](https://github.com/gfriloux/stc/commit/76bcc877beda880eccb8be131ffbc178ad6071fb))
- **relics**: let an operator see the impermanence bind mounts ([`05b64dd`](https://github.com/gfriloux/stc/commit/05b64dd618b1c5d5a309d6df23c66b83fc06bd6c))
- **relics**: correct the udisks2 line, which missed both ways ([`b3f196a`](https://github.com/gfriloux/stc/commit/b3f196acd4e2dda7ae0c5d58db3d50532d464661))
- **relics**: let core dumps be re-enabled for a debugging session ([`e8f7594`](https://github.com/gfriloux/stc/commit/e8f759428e1cc9301c32f4400ac69973caec3c35))
- **relics**: make the three sshd forwarding switches overridable ([`23b4cb6`](https://github.com/gfriloux/stc/commit/23b4cb6b8f59589fd0cc94f2ee158bca76581e1b))
- **relics**: leave Traefik's log rotation policy to the operator ([`fa83b19`](https://github.com/gfriloux/stc/commit/fa83b19a91c1a75ad331a07a15ddc84af4229b16))
- **relics**: set the sshd forwarding switches from options, not mkDefault ([`5c58bca`](https://github.com/gfriloux/stc/commit/5c58bcacb69c62c1faec3fbef0fd98a21e1d0506))
- **relics**: correct the false claim about core dumps and the PAM limit ([`9e8fa91`](https://github.com/gfriloux/stc/commit/9e8fa914e1907b7b0fb5ef7f03afedfa6f0fb259))
- **cogitator**: stop desktop's pinentry from discarding the consumer's ([`24c2085`](https://github.com/gfriloux/stc/commit/24c20855c03780abd3fb07b7efe5abb42f5c9b08))
- **cogitator**: make the advertised EFI escape real on the sarcophagi ([`f345ce8`](https://github.com/gfriloux/stc/commit/f345ce8dcb788df5526e7adc785590cc584e28c5))
- **relics**: give the networking relic a dhcp option ([`1edbf6e`](https://github.com/gfriloux/stc/commit/1edbf6e03e7b73594da2bd42853700c101676b1b))

### Documentation

- **plans**: plan the audit of options pinned at normal priority ([`24f218b`](https://github.com/gfriloux/stc/commit/24f218b4803947d1374501e7f4ecec534ba559ee))
- **plans**: sort every normal-priority definition in relics and cogitators ([`db9b388`](https://github.com/gfriloux/stc/commit/db9b38819a70975edae5d2a9d156cbe67b0d2df6))
- **reference**: state when a relic pins a value and when it proposes one ([`78a9100`](https://github.com/gfriloux/stc/commit/78a91005ea53b08d816f968a6494e268486837c3))
- **cogitator**: correct the Enginseer's override promises ([`5bb2bdd`](https://github.com/gfriloux/stc/commit/5bb2bdd1bd2a90c8b7952741981ea7a103480425))
- show the escape hatch where a reader would look for it ([`d0d0f2d`](https://github.com/gfriloux/stc/commit/d0d0f2da20440459feccb51c78d667304e095d29))
- **plans**: record the audit's execution, rulings included ([`904bf5a`](https://github.com/gfriloux/stc/commit/904bf5a5a1a84c4d477ee6f3ebd3e3d10cbe1039))
- **cogitator**: say what declining the socket proxy costs ([`3b40988`](https://github.com/gfriloux/stc/commit/3b409884862d1d07dd6f392dc7aa47e2fa4d5a21))
- **plans**: record the review's rulings, including where it was wrong ([`fb57077`](https://github.com/gfriloux/stc/commit/fb570773059ab12053c96818aa8bbf33ff20fc74))
- document the seal, its first finding, and its blind spot ([`bdc771e`](https://github.com/gfriloux/stc/commit/bdc771e4e0efe68d3f9b02c9751a5dbcac2752ca))

### Testing

- **provings**: exercise the Pipewire override in a booted VM ([`5e437ef`](https://github.com/gfriloux/stc/commit/5e437efc920c3454e4e54cb58e5fbedb218a5d92))
- **provings**: lock in CrowdSec-without-an-image, decouple the ALSA assert ([`1976b4d`](https://github.com/gfriloux/stc/commit/1976b4d54db1d79420995de7c2512c7d54b97721))
## [0.17.0] — 2026-10-18

### Documentation

- **reference**: record why no sudo hardening relic exists ([`f605650`](https://github.com/gfriloux/stc/commit/f605650d5ab0bc654ca72da9583318a104273d5a))
- **forge**: document nvfetcher and rule out the Renovate custom manager ([`cc2ded2`](https://github.com/gfriloux/stc/commit/cc2ded288f1e1e379384f86a98daff90236635f9))
- **reference**: record why no NTP relic exists ([`e7aec65`](https://github.com/gfriloux/stc/commit/e7aec6592a18b047e518955bcf907ea75dd19a52))
- **relics**: explain why the AWS NTP endpoint is a fallback ([`398b553`](https://github.com/gfriloux/stc/commit/398b553b2446ebc98b8e083fee44c4dc5ae96ec6))

### Features

- **forge**: add nvfetcher to the nixos dev shell ([`8686630`](https://github.com/gfriloux/stc/commit/8686630138fd72aa4443090f1bb8d3ee67475f99))
## [0.16.0] — 2026-10-18

### Bug Fixes

- **provings**: correct three sizes collapsed into two, and stop a comment overclaiming ([`4348f07`](https://github.com/gfriloux/stc/commit/4348f07044cbc952a54e2dcbafb8a2ddadf5fd83))
- **provings**: correct four counts, and two premises that survived in the header ([`3172b86`](https://github.com/gfriloux/stc/commit/3172b8699419623b2cf4cca47031589be405726e))
- **provings**: correct a mis-moved count, and a doc table that contradicted the code ([`d5852ec`](https://github.com/gfriloux/stc/commit/d5852ece5e29d3f7ef4e7e9a7130e1b0b545b53d))

### Documentation

- **plans**: plan v0.16.0 — le lot « les épreuves, palier 2 » ([`c231eaf`](https://github.com/gfriloux/stc/commit/c231eaf4d9b8fd56ee85c92758c74322831f7952))
- **provings**: record the AWS image proving and what it covers ([`3e7e7ca`](https://github.com/gfriloux/stc/commit/3e7e7ca9b9375661fce2613bb754a7e7a54104a9))
- **plans**: ledger du chantier 1 — deux prémisses d'assert fausses, et une propriété plus forte ([`153ab9f`](https://github.com/gfriloux/stc/commit/153ab9f5ab920fc795b0976bd798805a883f9705))
- **provings**: document the Home Manager proving mechanism ([`8170053`](https://github.com/gfriloux/stc/commit/81700536643660af9cf0b9b5f90fe6c504779f8e))
- **plans**: ledger du chantier 2 — six prémisses fausses sur où un réglage atterrit ([`12d486f`](https://github.com/gfriloux/stc/commit/12d486f0932bb3082354dd00fdc4312442a05ebe))
- **provings**: record the desktop proving and the cross-profile claim ([`7dc556a`](https://github.com/gfriloux/stc/commit/7dc556a6eaf85aeffc87049b5f53c61e0b1aa5e7))
- **plans**: ledger du chantier 3 — l'assert « inerte » quitte la VM ([`166b31d`](https://github.com/gfriloux/stc/commit/166b31d0b9776d507c606982c6c88f1d5291a935))

### Testing

- **provings**: boot the AWS image and prove the EBS pool grows ([`d6eacae`](https://github.com/gfriloux/stc/commit/d6eacae6bb98b91b99c5ce6296bc2ad7ee8374fd))
- **provings**: activate the enginseer profile in a VM and assert its claims ([`3e34073`](https://github.com/gfriloux/stc/commit/3e34073ca4607def99164cb4153b7e1faf300b15))
- **provings**: prove the desktop profile and its pinentry override ([`6ed8726`](https://github.com/gfriloux/stc/commit/6ed8726ba09a18cf2dd7c644a7258e199723682e))
## [0.15.0] — 2026-10-17

### Bug Fixes

- **provings**: correct the host-key persistence mechanism, and count to five ([`7e72529`](https://github.com/gfriloux/stc/commit/7e72529f1c763ffc0616dd73c0ee83e4ecc9bfec))
- **relics**: make a failed impermanence rollback impossible to miss ([`e1823a5`](https://github.com/gfriloux/stc/commit/e1823a5c0a3aa90a334e819fb1f5e4f0393e424a))
- **relics**: correct the emergencyAccess default, and guard what was unguarded ([`def358c`](https://github.com/gfriloux/stc/commit/def358cae9859e879bd5c9019a6666e34a787b83))

### Documentation

- **plans**: plan v0.15.0 — le lot « l'impermanence prouvée » ([`3a0f738`](https://github.com/gfriloux/stc/commit/3a0f738854cabc9c306e1a18b94daa3ab0427f4e))
- **provings**: settle the dreadnought scope note on ssh host keys ([`460b70a`](https://github.com/gfriloux/stc/commit/460b70a541ccf6fe833c570c719ac7638ba43511))
- **provings**: document the external-image proving pattern ([`c28e25b`](https://github.com/gfriloux/stc/commit/c28e25b87557ff68321af4fa12c9b2473aba017c))
- **relics**: document the impermanence rollback failure contract ([`5c0c338`](https://github.com/gfriloux/stc/commit/5c0c338aaaf00f65ac28adcf41f0aef70c5bb731))

### Testing

- **provings**: add sarcophagus-kvm proving booting the built qcow2 ([`d7e8ef4`](https://github.com/gfriloux/stc/commit/d7e8ef4124d943ed3e004aed0b70563ef4fbef15))
- **provings**: cover both sides of the rollback failure contract ([`3a1b332`](https://github.com/gfriloux/stc/commit/3a1b33270d51b87bc3c6182547e7c65eeb61a47d))
## [0.14.0] — 2026-10-17

### Bug Fixes

- **relics/plasma6**: make the documented X11 fallback reachable ([`8cbd8d5`](https://github.com/gfriloux/stc/commit/8cbd8d5e9a836321610009321d72396762e0a3db))
- **relics/aws**: make the serial getty overridable ([`b80ef10`](https://github.com/gfriloux/stc/commit/b80ef107822ac8df90b8161d767e2408fbf2bb86))

### Documentation

- **plans**: plan v0.14.0 — le lot « les épreuves, palier 1 » ([`1080a6a`](https://github.com/gfriloux/stc/commit/1080a6a37ecd5c2b480b049cf224baaf5c2fa689))
- **provings**: document the vm proving and the step the procedure skipped ([`4c3eaec`](https://github.com/gfriloux/stc/commit/4c3eaec78ad5362a9c9c8d8750a9ba5966a7d3c8))
- **plans**: ledger du chantier 1 — la primitive d'attente était fausse, pas le produit ([`67b9bac`](https://github.com/gfriloux/stc/commit/67b9bac4d8937a0f6392ef64dcb07c2153833668))
- **provings**: say what the vm proving proves about remote access ([`83436f9`](https://github.com/gfriloux/stc/commit/83436f9f1149bb98903dcb2b1cd91f42b4498555))
- **plans**: ledger — l'Important de la revue, et une justification fausse corrigée ([`b6a36af`](https://github.com/gfriloux/stc/commit/b6a36af3b77a3f855f7be991ba9fea85477829ef))
- **plans**: ledger — les Minor pris, les Minor reportés, et deux écarts au plan ([`28a5b7e`](https://github.com/gfriloux/stc/commit/28a5b7e7fe20def55a6aef8d302e1b7162cff580))
- **provings**: document the plasma proving and what it leaves out ([`bda6792`](https://github.com/gfriloux/stc/commit/bda67926157b16f8348046b645312ff63751206b))
- **plans**: ledger du chantier 2 — mesurer sur un nœud nu, et un chemin inféré qui était faux ([`217f55b`](https://github.com/gfriloux/stc/commit/217f55b5458e813d5af7fda8ca78f6c56f5fd142))
- **relics/plasma6**: the X11 fallback needs two settings, not one ([`e68e7d9`](https://github.com/gfriloux/stc/commit/e68e7d90ffca351090e6c9088741cb2d49c3fabf))
- **provings**: correct a false claim about tumbler, and say what is not asserted ([`8444bc9`](https://github.com/gfriloux/stc/commit/8444bc946acf6b20bf2f980351b5a151f1cd69bd))
- **plans**: ledger du chantier 2 — passe de correction, et un défaut produit ([`f292bd5`](https://github.com/gfriloux/stc/commit/f292bd5fd027032ad22283d012ce9d65185ca3b2))
- **provings**: document the gaming proving and unfree packages in a proving ([`4633ebf`](https://github.com/gfriloux/stc/commit/4633ebff6c41a64d27807df5ba9c55ab8d02587d))
- **plans**: ledger du chantier 3 — un assert du plan invalidé avant d'être écrit ([`a6b772d`](https://github.com/gfriloux/stc/commit/a6b772d547992883067669b2f80e66a1584f9b63))
- **provings**: correct the remote play ports, and what the unfree scoping buys ([`64960cf`](https://github.com/gfriloux/stc/commit/64960cfbe7465fc711ab4714f337e6a8997a18e9))
- **plans**: ledger du chantier 3 — passe de correction, dont deux faits faux de ma part ([`c94bdb4`](https://github.com/gfriloux/stc/commit/c94bdb4c730509b260b1f68001e733540ec63487))
- **provings**: document the dreadnought proving and what just test now costs ([`2ba7ac9`](https://github.com/gfriloux/stc/commit/2ba7ac95ff4efd9a3c443a153b0d78d861b20b50))
- **plans**: ledger du chantier 4 — la décision 6 tranchée dans le bon sens ([`1edaeac`](https://github.com/gfriloux/stc/commit/1edaeaca8c953a8982fb107729ee049a91e2f267))
- **relics/aws**: say that the serial console is a default, not a lock ([`8586f74`](https://github.com/gfriloux/stc/commit/8586f745c89d8ef57a5bd3577296ffd1adf99d2c))
- **provings**: correct the dreadnought scope note on four counts ([`84bda21`](https://github.com/gfriloux/stc/commit/84bda217213d9aeb00458ebc47d226297e13da5f))
- **plans**: ledger du chantier 4 — passe de correction, et une observation produit ([`f325490`](https://github.com/gfriloux/stc/commit/f325490ccc362fe0373c13612ec6d2e9a99499f0))

### Testing

- **provings**: prove the vm base profile boots as claimed ([`672449d`](https://github.com/gfriloux/stc/commit/672449d511a63224bd1f0ebbdaea42f20c79a0bb))
- **provings**: register the vm proving in the suite ([`1f42fc5`](https://github.com/gfriloux/stc/commit/1f42fc5c5b411115e5f30ca31b67dc2ec4c105cb))
- **provings**: prove a declared key actually authenticates ([`cceff0e`](https://github.com/gfriloux/stc/commit/cceff0ebb32f8e1334b5159a7730a5e3d5d16b14))
- **provings**: harden four assertions the review found weak ([`6092382`](https://github.com/gfriloux/stc/commit/6092382740085721c13903a52f257b58b8a4caba))
- **provings**: prove the plasma desktop profile wiring ([`23e3d2a`](https://github.com/gfriloux/stc/commit/23e3d2a619713b6f8773b4d784e0fe2f852c71d9))
- **provings**: register the plasma proving in the suite ([`1c25b6b`](https://github.com/gfriloux/stc/commit/1c25b6b4ac3ce269895a45537297ea3c6e074188))
- **provings**: assert what the plasma relics actually decide ([`874f046`](https://github.com/gfriloux/stc/commit/874f046341fd7889a0b23e317afbed7ac7a29be2))
- **provings**: prove the gaming profile wiring ([`7392686`](https://github.com/gfriloux/stc/commit/73926864fe157dc8385d140de863d1c034fad830))
- **provings**: register the gaming proving, built from a scoped unfree instance ([`7e38170`](https://github.com/gfriloux/stc/commit/7e38170a9c806a6cebe84f42d4e56eb7094a86a5))
- **provings**: fix the gaming assertions the review found wrong or empty ([`677de73`](https://github.com/gfriloux/stc/commit/677de7350cc6610b0aa15be06db1d7a184141664))
- **provings**: prove the dreadnought profile boots composed ([`9ee4cdd`](https://github.com/gfriloux/stc/commit/9ee4cdd70e7246adba83ba175e3e47bae5e3af2d))
- **provings**: register the dreadnought proving in the suite ([`e904217`](https://github.com/gfriloux/stc/commit/e904217a87dbb2de6a9986d3f8595b59c52a431b))
- **provings**: fix the dreadnought assertions the review found wrong or weak ([`3d5b41a`](https://github.com/gfriloux/stc/commit/3d5b41ae96292c83aab677c6a09210637c8f926c))
## [0.13.0] — 2026-10-11

### Bug Fixes

- **zfs**: stop forcing the root pool import by default ([`2db9685`](https://github.com/gfriloux/stc/commit/2db9685383eb0f0f91f6e06a79f21c28547b6105))

### Documentation

- **plans**: plan v0.13.0 chantier A — root pool import ([`fc0ea79`](https://github.com/gfriloux/stc/commit/fc0ea796c4281aeaefa71d0d677611470c664951))
- **local-vm**: the hostId warning no longer claims the import is forced ([`7a23266`](https://github.com/gfriloux/stc/commit/7a23266377c7515296e9b8ecb8326ec41188baee))
- **zfs**: document what the root-pool import guard protects ([`91da2f4`](https://github.com/gfriloux/stc/commit/91da2f4f84c33b4d9e9085e23a2c6032f5e17262))
- **plans**: ledger du chantier A — l'import non forcé est mesuré, pas supposé ([`0a13c45`](https://github.com/gfriloux/stc/commit/0a13c4539e8616b87f08f22dfd5b024e5757a0f0))
- **plans**: corriger la fausse piste SSH du ledger v0.13.0 ([`88d2cc3`](https://github.com/gfriloux/stc/commit/88d2cc3809fceeeed93e1654ac494f03f97bb8c8))
- **plans**: plan v0.13.0 chantier B — clés SSH système uniquement ([`ed8c6de`](https://github.com/gfriloux/stc/commit/ed8c6de3ebcc42daecece9987ad25f22cb689304))
- **hardening**: document the system-only authorized keys lockdown ([`734c428`](https://github.com/gfriloux/stc/commit/734c428d1f3f5c1f865dcdd760376d25422f936a))
- **plans**: ledger du chantier B — le verrou est prouvé par une authentification ([`5709283`](https://github.com/gfriloux/stc/commit/57092838b8d75006a6dec0cfb78744f9b3335ba5))

### Features

- **hardening/ssh**: read authorized keys only from the system path ([`eab7ca0`](https://github.com/gfriloux/stc/commit/eab7ca04b48ab7d7f8673094101e810501c099b3))
- **hardening/ssh**: fail the build when a Git forge would lose its keys ([`0dcfed4`](https://github.com/gfriloux/stc/commit/0dcfed4411f8bab01dc37f6a58c19797bc61601c))
- **hardening/ssh**: unlink stale forwarded sockets when forwarding is allowed ([`ecdf514`](https://github.com/gfriloux/stc/commit/ecdf514786946a0868bddcd85bebe99ed5ec2cc9))

### Testing

- **provings**: prove the system-only authorized keys path ([`09e309b`](https://github.com/gfriloux/stc/commit/09e309b51bf042f6d31a726d7adfc82d6f17d5e7))
## [0.12.0] — 2026-10-11

### Features

- **vm-variant**: boot an STC host as a local VM without secrets or images ([`4346aa6`](https://github.com/gfriloux/stc/commit/4346aa635f3b45a1d9fba0a784b1c02931667f4f))
- **pre-switch-checks**: guard against deploying the wrong closure ([`e4dceda`](https://github.com/gfriloux/stc/commit/e4dcedaf699b4e1ad0a09c31a062d46393241fd6))
## [0.11.0] — 2026-10-11

### Bug Fixes

- **docker-notify**: warn when a watched container has no visible healthcheck ([`90f8e33`](https://github.com/gfriloux/stc/commit/90f8e33f6861a9fb23d70b676d13717b225686c4))

### Features

- **docker-traefik**: validate certresolver and middleware references at eval time ([`94f204e`](https://github.com/gfriloux/stc/commit/94f204e627e0830fac95527c81216e13e8227ba3))
## [0.10.0] — 2026-10-11

### Bug Fixes

- **docker-server**: stop enabling autoPrune, it deletes container networks at boot ([`c9d3eb7`](https://github.com/gfriloux/stc/commit/c9d3eb774ace31262ac734eeff1fefc11e85ee10))

### Features

- **hardening-kernel**: panic on a kernel oops and bound the stop ([`dbd1f1c`](https://github.com/gfriloux/stc/commit/dbd1f1cd09a30a675759c885a1fdaca7d06b3505))
- **hardening-scheduler**: restrict cron and at to an explicit allowlist ([`61c7ac6`](https://github.com/gfriloux/stc/commit/61c7ac6acad392d3a5722b5fd803b74dc21f7c8d))
## [0.9.0] — 2026-10-10

### Bug Fixes

- **purity-seals**: try to work around dirty git bug with gitleaks ([`7149a65`](https://github.com/gfriloux/stc/commit/7149a658ed40b661ef0f87b864d9ed7aa34ef6ca))
- **provings**: match sshd -T keyword casing in the hardening proving ([`1873214`](https://github.com/gfriloux/stc/commit/187321480ff71926efd004c93bfd01d3f3a7af5c))

### Documentation

- **procedure**: let Claude run the full git flow ([`fd06b87`](https://github.com/gfriloux/stc/commit/fd06b8753e681eb84ce38de2da9b0060d1329d5e))
- **procedure**: document the interactive git batch rule ([`0089d50`](https://github.com/gfriloux/stc/commit/0089d507c21536ff1f9259e243e9a3ce9d13dc96))
- **procedure**: size a change before planning it ([`c485656`](https://github.com/gfriloux/stc/commit/c485656ebaba8562fcccd39c97a1ec0ccbe19319))
- **procedure**: add execution discipline (debug, verify, test, review, ledger) ([`811033d`](https://github.com/gfriloux/stc/commit/811033d3cd403bca2158cedd14b8c24820871011))
- **procedure**: extend the plan template with constraints and interfaces ([`80295ed`](https://github.com/gfriloux/stc/commit/80295edba27ce97d8581bcac8ae5ee11c567ea21))
- **procedure**: arbitrate the superpowers skills ([`1aa382d`](https://github.com/gfriloux/stc/commit/1aa382d9fa1b29578cb393a60c03c47b3290ece5))
- **procedure**: fix the findings from the fresh-context review ([`2b9a492`](https://github.com/gfriloux/stc/commit/2b9a4923031fa71d4bddcb1c96a864827c6b334d))
- **procedure**: point the ledger at the actual fix-pass commit ([`0318f92`](https://github.com/gfriloux/stc/commit/0318f922c5fc365d458fe04148a7b0baae3d6b96))
- **procedure**: rename the Probe path to Spike ([`12d77ac`](https://github.com/gfriloux/stc/commit/12d77ac63381de8e9365f337df619fe51e0eecec))
- **security**: state the ANSSI-BP-028 baseline and the no-CIS-claim ([`d9d2693`](https://github.com/gfriloux/stc/commit/d9d26934b641b754329bd702fd5bf67d0aac3ad7))
- **security**: rule password/lockout policy out of scope ([`6c09ba0`](https://github.com/gfriloux/stc/commit/6c09ba09a80aaa31327573648fd4cd4fdac080b7))

### Features

- **hardening-ssh**: add banner option and set LogLevel VERBOSE ([`725821b`](https://github.com/gfriloux/stc/commit/725821bc935ea8d73a25487f5657b8c0523f04f0))
- **hardening-modules**: blacklist legacy filesystem modules ([`5fa14e4`](https://github.com/gfriloux/stc/commit/5fa14e4b9064b8b1e1f0fcf693a6ff38f455ea38))
- **hardening-network**: log martians and add opt-in IPv6 RA rejection ([`109b4f0`](https://github.com/gfriloux/stc/commit/109b4f062bdf3b8c2668b8b7bbaf3d2e984f1330))
## [0.8.0] — 2026-09-26

### Bug Fixes

- **docs**: drop the tagline option removed in Starlight 0.42 ([`510b2d8`](https://github.com/gfriloux/stc/commit/510b2d8ee6a47eb37abbde57f6421a2402a4fd2c))

### Dependencies

- **deps**: Lock file maintenance ([`65567cb`](https://github.com/gfriloux/stc/commit/65567cb9d55e1d4036b3a975acf2cde42a9222f0))
- **deps**: Update DeterminateSystems/nix-installer-action action to v23 ([`007e183`](https://github.com/gfriloux/stc/commit/007e183f841467cacf24329583d389c73c560582))
- **deps**: Update GitHub Actions ([`b691a4c`](https://github.com/gfriloux/stc/commit/b691a4c2afb4f5dcfce09fd44b6b012ccca9d248))
- **deps**: Update dependency @astrojs/starlight to ^0.42.0 ([`7cfc332`](https://github.com/gfriloux/stc/commit/7cfc3320414f98c42b7e5e96f0307bdb6f3fac85))
- **deps**: Lock file maintenance ([`dad4608`](https://github.com/gfriloux/stc/commit/dad4608dbafe8745e43fc27f3116efa2cb0c4879))

### Documentation

- **readme**: add the STC emblem logo at the top of the README ([`3dba8e1`](https://github.com/gfriloux/stc/commit/3dba8e101cef58cb5d351919159b0e4977ed71b7))
- **site**: unify the site branding on the new STC logo ([`d594369`](https://github.com/gfriloux/stc/commit/d5943696ca79b383c179d9ad1d6ccc4a67b20c92))

### Features

- **forge**: add molecule inside ansible devshell ([`aabf2f4`](https://github.com/gfriloux/stc/commit/aabf2f45a272c2e5ee0a244e786f0c740eea1519))
## [0.7.3] — 2026-08-08

### Dependencies

- **deps**: Lock file maintenance ([`23a9a80`](https://github.com/gfriloux/stc/commit/23a9a80d79e4bfbf221bafe07563bef8bfdc74c0))
- **deps**: Update GitHub Actions ([`3f8aef8`](https://github.com/gfriloux/stc/commit/3f8aef87b4828ffcd1da7773fcec3efab50399d0))
- **deps**: upgrade astro to v7 and starlight to 0.41 ([`b8dd64d`](https://github.com/gfriloux/stc/commit/b8dd64d02593cd50790a5dbccf26d4e17927e853))

### Documentation

- **plans**: add plan for the Astro 7 / Starlight 0.41 upgrade ([`b888d04`](https://github.com/gfriloux/stc/commit/b888d048dba6472986077b0103f5ec4cf569b2d5))
- **plans**: record the outcome of the Astro 7 upgrade ([`7385320`](https://github.com/gfriloux/stc/commit/73853206950623bbd7e44e3316170f98dcf097d6))
- **plans**: fix the changelog rationale in the Astro 7 plan ([`d671f8e`](https://github.com/gfriloux/stc/commit/d671f8e30f4d71a64a3419c3905832455e2d5f3b))

### Refactoring

- **docs**: migrate content collections to the Content Layer API ([`f853c02`](https://github.com/gfriloux/stc/commit/f853c02728a796498bb8511ecf8373e2432f3a6e))
## [0.7.2] — 2026-08-08

### Bug Fixes

- **cogitator-enginseer**: let Atuin own Ctrl-R instead of fzf ([`edb901a`](https://github.com/gfriloux/stc/commit/edb901a1e41b3cc46112c5a7641cc942051283d3))
## [0.7.1] — 2026-08-08

### Bug Fixes

- **kitty**: drop gtk_engines from fonts package set ([`9a4b7b5`](https://github.com/gfriloux/stc/commit/9a4b7b55d9afea36656f130fa96416c6f17ee088))
## [0.7.0] — 2026-07-18

### Bug Fixes

- drop the fictional v3.0 (January 2027) deprecation timeline ([`6fd9024`](https://github.com/gfriloux/stc/commit/6fd90245f2da189f17d91efa7adcc489411e3906))

### Documentation

- track core project docs (DESIGN, CLAUDE, PROCEDURE_PLANS, SECURITY, MIGRATION) ([`98ddf69`](https://github.com/gfriloux/stc/commit/98ddf692e9cdb253904a0a825651290085c59d2a))
- document the working methods (plans, hybrid git, releases) ([`f24e96f`](https://github.com/gfriloux/stc/commit/f24e96ff917bc70d8d7db5f81d1f48d3529db423))
- **plans**: add v0.7.0 home baseline plan ([`45c370e`](https://github.com/gfriloux/stc/commit/45c370e8f46a6113e12ae91f8edc84d92491d5d3))

### Features

- **cogitator-enginseer**: add gpg, gh, nix-search-tv, micro settings and CLI packages ([`a6e4d21`](https://github.com/gfriloux/stc/commit/a6e4d21933dd91f13e1750544bfe66bccf785802))
- **cogitator-enginseer**: add gpg-agent with headless-safe pinentry default ([`5a65516`](https://github.com/gfriloux/stc/commit/5a655168009cef2cc4c3ef6a6a3a102a85093945))
- **cogitator-enginseer**: add ssh connection multiplexing ([`5aa5f5c`](https://github.com/gfriloux/stc/commit/5aa5f5cc5d15fcbc7a5b373132181e428b287654))
- **cogitator-desktop**: override gpg-agent pinentry to Qt and add libnotify ([`b3cf83b`](https://github.com/gfriloux/stc/commit/b3cf83b886632c3fb6d330546ecc44eb02755144))
## [0.6.0] — 2026-07-16

### Features

- **relics-hardening**: absorb exampleHost hand-rolled hardening into relics ([`00a1bea`](https://github.com/gfriloux/stc/commit/00a1bea68a553087920efa5c62abcc36d110fa56))
- **cogitator-workstation**: add hardened workstation profile ([`ad5f525`](https://github.com/gfriloux/stc/commit/ad5f525d76dfee7485de1ec7ed11ea25af8b4936))

### Testing

- **provings**: add docker-server wiring proving ([`875375b`](https://github.com/gfriloux/stc/commit/875375b8a06641d0516839f6b384a1adbfd1890c))
## [0.5.0] — 2026-07-13

### Bug Fixes

- **purity-seals**: do not use --exclude by default ([`c011bde`](https://github.com/gfriloux/stc/commit/c011bde521aa3e5d66757d8d66468119a0ea08e0))

### Refactoring

- **relics-docker**: make notify transport-agnostic (drop hardcoded ntfy) ([`645b01f`](https://github.com/gfriloux/stc/commit/645b01f16dd686dfaf6eb2a35a2308416152f023))
- **relics-docker**: require explicit image on infra relics (no pinned defaults) ([`f23853d`](https://github.com/gfriloux/stc/commit/f23853d0da4b492cfd15fd66da4e3fd1108e5447))
## [0.4.0] — 2026-07-04

### Bug Fixes

- **enginseer**: set catppuccin.autoEnable explicitly ([`e34855c`](https://github.com/gfriloux/stc/commit/e34855c53cb673428db43a318dc4405a98eaa11f))

### Documentation

- **provings**: document the provings pillar (EN + FR) ([`b56b568`](https://github.com/gfriloux/stc/commit/b56b568f12ede26a51967ec24f35042e7c847dc6))
- **hardening**: annotate rules with ANSSI-BP-028 references ([`b549ea4`](https://github.com/gfriloux/stc/commit/b549ea4ed9d8aeea10e9e0018d404ee2345b0a68))
- **reference**: add ANSSI-BP-028 compliance matrix (EN + FR) ([`4483a14`](https://github.com/gfriloux/stc/commit/4483a1488b867b59d71441fe3e326e393e10d5f7))

### Testing

- **provings**: add hardening nixosTest and provings pillar wiring ([`9f631f0`](https://github.com/gfriloux/stc/commit/9f631f090dee2dd207fca889916b108ea5524ec3))
## [0.3.0] — 2026-07-03

### Documentation

- **forge**: document Purity Seals, remove nix-checks references ([`90124ec`](https://github.com/gfriloux/stc/commit/90124eccf08e2106282e1dfa40f56f67fe8b0f1a))

### Features

- **forge-purity-seals**: internalize CI checks as stc.lib.puritySeals ([`bab9741`](https://github.com/gfriloux/stc/commit/bab9741d065c53ed538644d2bff3c308def2cd9f))

### Refactoring

- **forge-templates**: consume stc.lib.puritySeals instead of stc.inputs.nix-checks ([`b13e765`](https://github.com/gfriloux/stc/commit/b13e7658adc0cdeb267fe59e6379c03d1e22278f))
## [0.2.2] — 2026-06-08

### Bug Fixes

- **hardening-filesystem**: fire hidepid warning on Plasma (|| not or) ([`3a85e09`](https://github.com/gfriloux/stc/commit/3a85e0947f54a630cad11a34753c5736a0f9f2d9))
- **relics-aws**: derive partition separator for Xen devices ([`f0339de`](https://github.com/gfriloux/stc/commit/f0339deb95ee25d436d62a53d23d25ee9ff61ed7))

### Documentation

- **cogitator-sarcophagus**: clarify disko block is descriptive, fix partition comments ([`a621d67`](https://github.com/gfriloux/stc/commit/a621d67d706a24250c8d707aa13714b031c07bd0))
- correct ssh keepalive semantics, traefik dashboard loopback, local-vm drive path ([`4706dbc`](https://github.com/gfriloux/stc/commit/4706dbc9d3425a727099b0d11481ad00f817edec))
- **docker-notify**: note that a persistently-unhealthy container stops ([`84f7ff4`](https://github.com/gfriloux/stc/commit/84f7ff417bdf9b55480f318965e754056eed798a))

### Features

- **cogitator-vm**: make user lingering opt-in (default true) ([`bca293b`](https://github.com/gfriloux/stc/commit/bca293b7dabcf79421becfee868758fc878a3db3))
- **hardening-network**: make reverse-path filter mode configurable ([`eede806`](https://github.com/gfriloux/stc/commit/eede8062c0b42103f8c727833c943aedf3403d05))
- **hardening-kernel**: restrict ptrace via yama.ptrace_scope ([`5b97fe7`](https://github.com/gfriloux/stc/commit/5b97fe7138dff118fa988fcff0e9a8293c41fea2))
- **hardening-ssh**: assert OpenSSH supports the post-quantum kex ([`04aa188`](https://github.com/gfriloux/stc/commit/04aa188d8692ae25332683eb718bed2a5e52d5ba))

### Refactoring

- **cogitator-sarcophagus-kvm**: declare fileSystems explicitly like aws ([`91cce27`](https://github.com/gfriloux/stc/commit/91cce270e25defdf290f4ff386feb5668e9e93dc))
- **relics-zfs**: guard autoSnapshot on dataset existence instead of || true ([`e0abebf`](https://github.com/gfriloux/stc/commit/e0abebf624462d98c75de269d862381d868b1fb1))
## [0.2.1] — 2026-06-06

### Bug Fixes

- **relics-vaultwarden**: set DOMAIN for proxy/WebAuthn correctness ([`70ba5a2`](https://github.com/gfriloux/stc/commit/70ba5a2d1635f0ee57ace3721f9eb366b5f25524))
- **relics-hardening**: PQ SSH key exchange and hidepid/desktop warning ([`aa27640`](https://github.com/gfriloux/stc/commit/aa276402a050fe5d82058cb6a2511714ee119f20))
- **relics-docker-notify**: match health-watch label value, not presence ([`65dff71`](https://github.com/gfriloux/stc/commit/65dff714ff359c6260b4ffba7199b713616e549c))
- **lib-docker**: drop destructive ExecStop from mkNetwork ([`c980744`](https://github.com/gfriloux/stc/commit/c980744ceaef2d166905e0626353505c2d9f4788))
- **relics-docker**: reliable web network, soft crowdsec dep, USR1 logs, digest pin ([`ad2d365`](https://github.com/gfriloux/stc/commit/ad2d3655ed9db0ddabe536d7c2101a33eeee3d83))
- **relics-aws**: run growpart as a boot oneshot, not an activation script ([`f14d5dd`](https://github.com/gfriloux/stc/commit/f14d5dda0b35d9f8d1dd4591e3d5670e181fe00c))

### Documentation

- describe CrowdSec as IDS/IPS, not WAF, in indexes and README ([`76c3b7e`](https://github.com/gfriloux/stc/commit/76c3b7e911f4075401236995cbc06cb4f471209c))
- **relics-traefik**: explain native vs Docker deployments and ACME challenge ([`68456c3`](https://github.com/gfriloux/stc/commit/68456c3ab706df27d8529d4fcc736767f125f9c7))
- **cogitator-sarcophagus-kvm**: fix contradictory EFI/BIOS header comment ([`07d59db`](https://github.com/gfriloux/stc/commit/07d59dbfca9f67cd2323b57fd5e214fa7358db10))
- **schematics-local-vm**: warn on placeholder hostId and password ([`7e09f1e`](https://github.com/gfriloux/stc/commit/7e09f1e76156d667de24c266b79255d78537a36a))
## [0.2.0] — 2026-06-06

### Bug Fixes

- **relics**: impermanence: zfs rollback will now work ([`c647cda`](https://github.com/gfriloux/stc/commit/c647cda52adb343827b055d39d2f3766eb65040e))
- **relics**: mount Docker socket read-only in Traefik container ([`b4b9a56`](https://github.com/gfriloux/stc/commit/b4b9a5634da8042a67bd250e9ed009569d1afb01))
- **relics**: disable Vaultwarden signups and invitations by default ([`80b67e3`](https://github.com/gfriloux/stc/commit/80b67e393bf7f157d600893d8dd2e4d35e6e256d))
- **relics**: replace core_pattern /bin/false with systemd.coredump.enable = false ([`bea7c8d`](https://github.com/gfriloux/stc/commit/bea7c8de74c7be803723a2e7336f440823a65fa0))
- **relics**: remove no-op kernel.unprivileged_userns_clone sysctl and gaming option ([`f26cd36`](https://github.com/gfriloux/stc/commit/f26cd363122151711abfe9a0c58e56f201626007))
- **relics**: use %p instead of %n in OnFailure to avoid double .service suffix ([`9cc9fbf`](https://github.com/gfriloux/stc/commit/9cc9fbf888e9da18b25784c5c51ed9d64662f636))
- **relics-traefik**: drop sensitive headers from native access log ([`acdaa52`](https://github.com/gfriloux/stc/commit/acdaa522eb541c4c1ff49511cfa16ffe20dd6969))
- **relics-docker-traefik**: order docker-network-web before traefik ([`0ff42f4`](https://github.com/gfriloux/stc/commit/0ff42f4e0ca3316454f02831a545cf290280d74a))
- **relics-docker-notify**: target the real systemd unit for watched containers ([`b804e68`](https://github.com/gfriloux/stc/commit/b804e6887a8e131be664a0f320d3ad731cf1d01b))
- **relics**: make persistence conditional on impermanence and honor persistPath ([`7e1b80a`](https://github.com/gfriloux/stc/commit/7e1b80a2f16b27b82040c6837c3d125e380b1c1f))
- **relics-docker-traefik**: guard crowdsec option reference for standalone use ([`0690f9b`](https://github.com/gfriloux/stc/commit/0690f9b370fd0cd42aed94674122175a3dd50595))
- remove unused bindings flagged by deadnix ([`d9a56d0`](https://github.com/gfriloux/stc/commit/d9a56d025fcd910d00cc2d3432a5fe301d670324))
- **relics-vaultwarden**: remove deprecated WEBSOCKET_ENABLED ([`ed1281c`](https://github.com/gfriloux/stc/commit/ed1281ca729e515f71db6a9a91462b1cab570fbb))
- **relics-zfs**: move ZED debug log out of world-readable /tmp ([`b59d5e7`](https://github.com/gfriloux/stc/commit/b59d5e7d56a1050f7765c4d8a8bc2771d4620463))
- **relics-docker-traefik**: disable dashboard by default and fix description ([`a0c1a95`](https://github.com/gfriloux/stc/commit/a0c1a9558a6ea0884bb8ef8f08853be27a3fbab5))

### Documentation

- **all**: fix width of tables ([`c02c6b5`](https://github.com/gfriloux/stc/commit/c02c6b5d25758dc0c4a57b6d5db11fee4a4c09ca))
- **all**: update namespaces ([`9c5a4a6`](https://github.com/gfriloux/stc/commit/9c5a4a64313504754c6011bab5737d7e8b2a77e2))
- **all**: better. ([`936a8ec`](https://github.com/gfriloux/stc/commit/936a8ece38f391e76e905f888a14ee9e951bbb79))
- **all**: disable Vaultwarden signups and invitations by default ([`3ab225e`](https://github.com/gfriloux/stc/commit/3ab225edbaa23b26b31c2ef8a78276bb8f0fcd64))
- **relics**: remove no-op kernel.unprivileged_userns_clone sysctl and gaming option ([`1441a76`](https://github.com/gfriloux/stc/commit/1441a76c6a6d6af633b1267237b3e75cc4d1f34f))
- add root README ([`2731349`](https://github.com/gfriloux/stc/commit/273134929d6643b1e7f7b6a5d61499f47531b931))
- **relics-aws**: document random.trust_cpu trade-off ([`99404b5`](https://github.com/gfriloux/stc/commit/99404b541a87ccf7074aada116ad90915e430bce))
- **relics-docker-notify**: warn about public ntfy.sh default ([`707ad44`](https://github.com/gfriloux/stc/commit/707ad449e1789b789ff2ac76b8e05ba0bc26658b))
- **schematics-dreadnought**: strengthen NOPASSWD/hostId warnings ([`8d4355e`](https://github.com/gfriloux/stc/commit/8d4355e3117161e18f9928e9203b2b5294f730f8))
- **schematics**: document per-schematic flake.lock trade-off ([`c3d023f`](https://github.com/gfriloux/stc/commit/c3d023f9c1015e27f205ea2d9638fb0ff0b7f00e))
- use canonical stc.relics.* namespace in examples ([`db2bb1a`](https://github.com/gfriloux/stc/commit/db2bb1ab85bd0159ed043ae4f6824c993a093488))

### Features

- **relics**: add docker-socket-proxy and route Traefik through it ([`58cd655`](https://github.com/gfriloux/stc/commit/58cd6551495de925f8e6f3307ddd18f705c1470d))
- **BREAKING** **cogitator-vm**: make docker opt-in (default false) ([`ad7669c`](https://github.com/gfriloux/stc/commit/ad7669c9107a7cf8bd7c89294d47fe9b9f81ca12))
- **BREAKING** **relics-zfs**: add kernel selection, default to LTS ([`322ea10`](https://github.com/gfriloux/stc/commit/322ea1002d391047ba6dc35662675c39e183f2c1))

### Refactoring

- **all**: stabilize namespace ([`6bae1b7`](https://github.com/gfriloux/stc/commit/6bae1b787fb7b9558ddd85831f552e562e4d5dd2))
- apply statix fixes and disable repeated_keys lint ([`83875cf`](https://github.com/gfriloux/stc/commit/83875cfdb9fd00e4d2ad57b62e431d1d49f7e65b))
- **BREAKING** **relics-docker-traefik**: rename ACME resolver to letsencrypt ([`50821ec`](https://github.com/gfriloux/stc/commit/50821ec70709c4ae3a67b63cade112242cf0a5f3))
## [0.1.0] — 2026-06-02

### Documentation

- **all**: fix base url ([`de7a7cf`](https://github.com/gfriloux/stc/commit/de7a7cf5090b96307bc3abdede599b8a10c52c37))
- **all**: update style ([`7a5b15b`](https://github.com/gfriloux/stc/commit/7a5b15b5710c7fc9013056c735af4df024f77a6b))
- **all**: document new relics/cogitators ([`83a469d`](https://github.com/gfriloux/stc/commit/83a469d88cff415c97e4123f5affb905e754fd1d))
- **all**: add plasma-manager ([`d80ae9b`](https://github.com/gfriloux/stc/commit/d80ae9bb6a1e8d4e0fc2aa5748984cc32d96c8ad))
- **all**: updates ([`ebdaa6e`](https://github.com/gfriloux/stc/commit/ebdaa6ea893907a64fe5aae269956c30abb55228))
- **all**: document new options ([`8a2b020`](https://github.com/gfriloux/stc/commit/8a2b0204861a532984c39bf41128b530839cba54))
- **all**: fix links for github ([`80a9588`](https://github.com/gfriloux/stc/commit/80a95888488957b8f9f262c2375c6e7e7535afb4))
- **all**: add new cogitators/schematics ([`05ccaab`](https://github.com/gfriloux/stc/commit/05ccaabb26ae5eb4ab2dca363d3f4e7dd202c3a2))

### Features

- **all**: first version ([`22eebca`](https://github.com/gfriloux/stc/commit/22eebcab468a44894e959bddfcf43d06e8916d3e))
- **all**: add relics/cogitators for my desktop PC ([`3b33715`](https://github.com/gfriloux/stc/commit/3b33715f63a2a408427b0118077e920aec8b3aaf))
- **all**: add plasma-manager ([`6c0ec65`](https://github.com/gfriloux/stc/commit/6c0ec65bf4d7b6b8b504469a375a88d176aa3752))
- **all**: add packages ([`0eaae36`](https://github.com/gfriloux/stc/commit/0eaae366bf55dea9cdfe9dcc33a01c653d95741b))
- **all**: add options ([`f502b03`](https://github.com/gfriloux/stc/commit/f502b0327fadc3f88995873fd459d14a38fc8b14))
- **all**: new cogitators ([`8a5cf4a`](https://github.com/gfriloux/stc/commit/8a5cf4a1d914cf5d2fc056837e8a8fc279e548a7))


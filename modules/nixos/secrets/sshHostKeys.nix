/**
   Module to ensure the generation of SSH host keys,
   even if the openssh service is not enabled.

   Since by default, our secrets module uses the SSH host keys
   for secret decryption at runtime, this module ensures that
  the keys are generated and available at runtime even
  for hosts without the openssh service enabled.
  */
{ pkgs
, lib
, config
, ...
}: with lib; with builtins; with types;
let
  cfg = config.noxa.sshHostKeys;
  cfgOpenssh = config.services.openssh or { };
in
{
  options.noxa.sshHostKeys = {
    generate = mkOption {
      type = bool;
      default = !cfgOpenssh.enable or true;
      description = ''
        Generates SSH host keys on boot even if the openssh service is not enabled.
      '';
    };

    hostKeysPrivate = mkOption {
      type = listOf str;
      description = ''
        List of SSH private host keys, accessible during runtime.
      '';
      readOnly = true;
    };

    publicKey = mkOption {
      type = nullOr str;
      default =
        let key = config.noxa.secrets.options.hostPubkey or null; in
        if key != null && hasPrefix "ssh-" key then key else null;
      defaultText = literalExpression ''
        config.noxa.secrets.options.hostPubkey, if it is an SSH key ("ssh-..."), else null
      '';
      example = "ssh-mldsa44-ed25519 AAAA...";
      description = ''
        Public SSH host key of this node (`<type> <base64>`). SSH grants to this node pin it in
        their known_hosts (`ssh.grants.<name>.to.sshFingerprint`); null means no pinning, the
        user's `~/.ssh/known_hosts` is used.

        Defaults to `noxa.secrets.options.hostPubkey` while that is the SSH host key (age
        converts ed25519 SSH keys). Set it explicitly once the secrets use a dedicated age key
        (e.g. a post-quantum `age1pq1...` recipient, which isn't an SSH key), and to the
        `ssh-mldsa44-ed25519` host key to authenticate the node post-quantum: only the pinned
        key type is accepted, so pinning just the ML-DSA key rules out a downgrade to ed25519.
      '';
    };

    impermanencePathOverride = mkOption {
      type = nullOr str;
      default = null;
      description = ''
        Override the storage location for the ssh keys. Since some modules, like the `noxa.secrets` module,
        depend on the keys being stored on a mounted disk during configuration activation, and not
        expose functionality of systemd orderings, this option can be used to override the
        storage location of the keys; useful when using impermanence setups.
      '';
    };
  };

  config =
    let
      resolvePath = path:
        if cfg.impermanencePathOverride != null
        then (replaceStrings [ "/etc/ssh/" ] [ cfg.impermanencePathOverride ] path)
        else path;
    in
    {
      noxa.sshHostKeys.hostKeysPrivate = map (key: resolvePath key.path) cfgOpenssh.hostKeys;

      systemd.services.genHostKeys = mkIf (cfg.generate) {
        description = "Generate SSH Host Keys";
        wantedBy = [ "local-fs.target" ];
        before = [ "sshd.service" ];
        after = [ "local-fs.target" ];
        serviceConfig.Type = "oneshot";
        script = ''
          # Make sure we don't write to stdout, since in case of
          # socket activation, it goes to the remote side (#19589).
          exec >&2

          ${flip concatMapStrings cfgOpenssh.hostKeys (k: let path = resolvePath k.path; in ''
            if ! [ -s "${path}" ]; then
                if ! [ -h "${path}" ]; then
                    rm -f "${path}"
                fi
                mkdir -m 0755 -p "$(dirname '${k.path}')"
                ${pkgs.openssh}/bin/ssh-keygen \
                  -t "${k.type}" \
                  ${optionalString (k ? bits) "-b ${toString k.bits}"} \
                  ${optionalString (k ? rounds) "-a ${toString k.rounds}"} \
                  ${optionalString (k ? comment) "-C '${k.comment}'"} \
                  ${optionalString (k ? openSSHFormat && k.openSSHFormat) "-o"} \
                  -f "${path}" \
                  -N ""
            fi
          '')}
        '';
      };
    };
}

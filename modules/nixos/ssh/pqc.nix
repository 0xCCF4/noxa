/**
   Post-quantum SSH client settings for the noxa-managed nodes.

   Requires hybrid post-quantum key exchange (ML-KEM / sntrup761 + X25519) when connecting
   to the own nodes, and, once every node offers it, ML-DSA host keys. Only for the own
   nodes, not globally: external servers (GitHub, GitLab, ...) may not offer it yet.
*/
{ config, lib, ... }: with lib; with builtins;
let
  cfg = config.ssh.postQuantum;
  # optional: hosts built without a noxa node context have no `noxaConfig` module argument
  nodeNames = attrNames (config._module.args.noxaConfig.nodes or { });
in
{
  options.ssh.postQuantum = with types; {
    enable = mkOption {
      type = bool;
      default = true;
      description = ''
        Require post-quantum key exchange (`kexAlgorithms`) when connecting to `hostPatterns`
        and through SSH grants. Harvest-now-decrypt-later: classic key exchange (X25519,
        ECDH, DH) recorded today can be decrypted by a future quantum computer.
      '';
    };

    kexAlgorithms = mkOption {
      type = listOf str;
      default = [
        "mlkem768x25519-sha256"
        "sntrup761x25519-sha512"
        "sntrup761x25519-sha512@openssh.com"
      ];
      description = "The key exchange algorithms allowed towards the own nodes; hybrid post-quantum only.";
    };

    mldsaHostKeysOnly = mkOption {
      type = bool;
      default = false;
      description = ''
        Only accept post-quantum `ssh-mldsa44-ed25519` host keys from `hostPatterns`
        (OpenSSH >= 10.6). Enable once every node offers that host key.
      '';
    };

    hostPatterns = mkOption {
      type = listOf str;
      default = nodeNames ++ map (name: "${name}.*") nodeNames;
      defaultText = literalExpression ''nodeNames ++ map (name: "''${name}.*") nodeNames'';
      example = [ "*.vlan" "server.example.com" ];
      description = ''
        `Host` patterns of the own machines the settings apply to. Add the names you reach
        them under, if they don't start with the node name.
      '';
    };
  };

  config = mkIf (cfg.enable && cfg.hostPatterns != [ ]) {
    programs.ssh.extraConfig = ''
      Host ${concatStringsSep " " cfg.hostPatterns}
        KexAlgorithms ${concatStringsSep "," cfg.kexAlgorithms}
      ${optionalString cfg.mldsaHostKeysOnly "  HostKeyAlgorithms ssh-mldsa44-ed25519"}
    '';
  };
}

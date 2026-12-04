## networking\.hostName

Mocked for documentation purposes\.



*Type:*
string



*Default:*

```nix
"<noxa-host-id>"
```



## ssh\.grants



Grant SSH access from from node users to to node users\.



*Type:*
attribute set of (submodule)



*Default:*

```nix
{ }
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.commands



Function that evaluates to a list of commands the user is allowed to execute on the target node\. If empty, all commands are allowed\.

This function will be called with the pkgs\.callPackage function taken from the target node\.



*Type:*
function that evaluates to a(n) list of ((submodule) or package convertible to it)



*Default:*

```nix
<function>
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.commands\.\<function body>\.\*\.aliases



The SSH command that is requested by the user, mapping to this command\.



*Type:*
list of string



*Default:*

```nix
[ ]
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.commands\.\<function body>\.\*\.command



The command to allow\.



*Type:*
string or package convertible to it

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.commands\.\<function body>\.\*\.passParameters



Whether to pass any parameters given by the user to the command\.



*Type:*
boolean



*Default:*

```nix
false
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.extraConnectionOptions



Additional SSH connection options to use when connecting to the target node\.

View man SSH(8) - AUTHORIZED_KEYS



*Type:*
list of string



*Default:*

```nix
[ ]
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.from



Source user name\.



*Type:*
string

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.name



Alias name under which the user can ` ssh {alias} ` to the target\.



*Type:*
string



*Default:*

```nix
"<name>"
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.options\.agentForwarding



Apply the “agent-forwarding” option to this SSH key, allowing SSH agent forwarding\.



*Type:*
boolean



*Default:*

```nix
false
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.options\.allowPortForwarding



Whether to set the port-forwarding option for this SSH key\.



*Type:*
boolean



*Default:*

```nix
false
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.options\.extraOptions



Additional configuration options to add authorized_key for this grant\.



*Type:*
list of string



*Default:*

```nix
[ ]
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.options\.listen



Apply the “permitlisten” option to this SSH key, remote listening and
forwarding of ports to local ports\.



*Type:*
list of string



*Default:*

```nix
[ ]
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.options\.open



Apply the “permitopen” option to this SSH key, allowing to open
specific host:port combinations\.



*Type:*
list of string



*Default:*

```nix
[ ]
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.options\.pty



Apply the “pty” option to this SSH key, allowing to allocate a pseudo-terminal\.



*Type:*
boolean



*Default:*

```nix
false
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.options\.restrict



Apply the “restrict” option to this SSH key, disabling every feature
except executing commands\. Disabling this option, will circumvent all
other options set via \.options \.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.options\.x11Forwarding



Apply the “x11-forwarding” option to this SSH key, allowing X11 forwarding\.



*Type:*
boolean



*Default:*

```nix
false
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.resolvedCommands



The resolved commands after evaluating the ` commands ` function\.



*Type:*
(list of ((submodule) or package convertible to it)) or string *(read only)*

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.showAvailableCommands



If set to true, when the user tries to execute an unauthorized command,
the list of available commands will be shown\.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.sshGenKeyType



When generating SSH keys use this key type\. ` mldsa44-ed25519 ` is post-quantum
(ML-DSA-44 + Ed25519 hybrid, OpenSSH >= 10\.6); the target host must accept it
(` PubkeyAcceptedAlgorithms `), older OpenSSH versions cannot use the key\.



*Type:*
one of “mldsa44-ed25519”, “ed25519”, “rsa”



*Default:*

```nix
"mldsa44-ed25519"
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.to



Destination node and user\.



*Type:*
submodule



*Default:*

```nix
"<to>"
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.to\.extraOptions



Additional configuration options to add to the SSH config for this grant\. Keys are literal ssh_config/programs\.ssh\.settings directive names (e\.g\. HostName, ForwardAgent), passed through unchanged\.



*Type:*
anything



*Default:*

```nix
{ }
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.to\.hostname



Hostname or IP address of the target node\.

Multiple addresses may be specified by providing a executable
each that when exiting with code 0 selects the corresponding address,
see the example value\.



*Type:*
string or attribute set of (submodule)



*Default:*

```nix
"<to.node>"
```



*Example:*

```nix
{
  local = {
    command = "ping -c 1 -W 1 192.168.0.55 > /dev/null";
    host = "192.168.0.55";
    priority = 10;
  };
  public = {
    command = "true";
    host = "host.example.com";
    priority = 20;
  };
}
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.to\.node



Destination node name\.



*Type:*
string

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.to\.port



SSH port of the target node\.



*Type:*
signed integer



*Default:*

```nix
22
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.to\.sshFingerprint



Expected SSH host key of the destination node (` <type> <base64> `), pinned in the grant’s known_hosts\. Defaults to the destination’s ` noxa.sshHostKeys.publicKey `\.



*Type:*
null or string



*Default:*

```nix
null
```

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.grants\.\<name>\.to\.user



Destination user name\.



*Type:*
string

*Declared by:*
 - [noxa/modules/nixos/ssh/options\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/options.nix)



## ssh\.postQuantum\.enable



Require post-quantum key exchange (` kexAlgorithms `) when connecting to ` hostPatterns `
and through SSH grants\. Harvest-now-decrypt-later: classic key exchange (X25519,
ECDH, DH) recorded today can be decrypted by a future quantum computer\.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [noxa/modules/nixos/ssh/pqc\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/pqc.nix)



## ssh\.postQuantum\.hostPatterns



` Host ` patterns of the own machines the settings apply to\. Add the names you reach
them under, if they don’t start with the node name\.



*Type:*
list of string



*Default:*

```nix
noxa.managedNodes ++ map (name: "${name}.*") noxa.managedNodes
```



*Example:*

```nix
[
  "*.vlan"
  "server.example.com"
]
```

*Declared by:*
 - [noxa/modules/nixos/ssh/pqc\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/pqc.nix)



## ssh\.postQuantum\.kexAlgorithms



The key exchange algorithms allowed towards the own nodes; hybrid post-quantum only\.



*Type:*
list of string



*Default:*

```nix
[
  "mlkem768x25519-sha256"
  "sntrup761x25519-sha512"
  "sntrup761x25519-sha512@openssh.com"
]
```

*Declared by:*
 - [noxa/modules/nixos/ssh/pqc\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/pqc.nix)



## ssh\.postQuantum\.mldsaHostKeysOnly



Only accept post-quantum ` ssh-mldsa44-ed25519 ` host keys from ` hostPatterns `
(OpenSSH >= 10\.6)\. Enable once every node offers that host key\.



*Type:*
boolean



*Default:*

```nix
false
```

*Declared by:*
 - [noxa/modules/nixos/ssh/pqc\.nix](https://github.com/0xCCF4/noxa/tree/main/modules/nixos/ssh/pqc.nix)



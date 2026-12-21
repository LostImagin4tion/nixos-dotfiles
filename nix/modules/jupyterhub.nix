{ config, lib, pkgs, ... }:

let
  owner = "lostimagination";
  guests = config.workstation.jupyterGuests;
  users = [ owner ] ++ builtins.attrNames guests;
  guestGroup = "jupyter-guests";
  hub = config.services.jupyterhub;
  # PyPI wheels require these shared libraries outside a normal Nix closure.
  libraries = lib.makeLibraryPath [
    pkgs.stdenv.cc.cc
    pkgs.zlib
    pkgs.libGL
    pkgs.glib
  ];
in
{
  options.workstation.jupyterGuests = lib.mkOption {
    type = lib.types.attrsOf (lib.types.nonEmptyListOf lib.types.singleLineStr);
    default = { };
    description = "Local JupyterHub guests and the public keys for their LAN tunnels.";
  };

  config = {
    assertions = [
      {
        assertion = lib.all (name:
          name != owner
          && name != "root"
          && builtins.match "[a-z][a-z0-9_-]*" name != null
        ) (builtins.attrNames guests);
        message = "Use separate, lowercase Linux user names for JupyterHub guests.";
      }
    ];

    users.groups.${guestGroup} = { };
    users.users = lib.mapAttrs (_: keys: {
      isNormalUser = true;
      homeMode = "700";
      extraGroups = [ guestGroup ];
      openssh.authorizedKeys.keys = map (key:
        ''from="192.168.1.0/24" ${key}''
      ) keys;
    }) guests;

    # Only trust the administrator-managed keys. Guests can write to their homes.
    services.openssh.extraConfig = lib.mkIf (guests != { }) ''
      Match Group ${guestGroup}
        AuthorizedKeysFile /etc/ssh/authorized_keys.d/%u
        AuthenticationMethods publickey
        PasswordAuthentication no
        KbdInteractiveAuthentication no
        MaxSessions 0
        AllowTcpForwarding local
        PermitOpen ${hub.host}:${toString hub.port}
        AllowStreamLocalForwarding no
        AllowAgentForwarding no
        PermitTTY no
        PermitUserRC no
      Match all
    '';

    environment.systemPackages = [ pkgs.uv ];
    security.pam.services.jupyterhub = { };
    systemd.services.jupyterhub.serviceConfig.StateDirectoryMode = "0700";
    services.jupyterhub = {
      enable = true;
      host = "127.0.0.1";
      port = 28473;
      extraConfig = ''
        c.PAMAuthenticator.service = "jupyterhub"
        c.Authenticator.allow_all = False
        c.Authenticator.allow_existing_users = False
        c.Authenticator.allowed_users = set(${builtins.toJSON users})

        c.SystemdSpawner.ip = "127.0.0.1"
        c.SystemdSpawner.disable_user_sudo = True
        c.SystemdSpawner.isolate_tmp = True
        c.SystemdSpawner.isolate_devices = False  # CUDA needs /dev/nvidia*
        c.SystemdSpawner.default_shell = "${pkgs.fish}/bin/fish"
        c.SystemdSpawner.extra_paths = ["/run/current-system/sw/bin"]
        # Keep the JUPYTER_PATH configured by the NixOS module.
        c.SystemdSpawner.environment.update({
            "UV_PYTHON": "${pkgs.python312.interpreter}",
            "UV_PYTHON_DOWNLOADS": "never",
            "LD_LIBRARY_PATH": "/run/opengl-driver/lib:${libraries}",
            "SSL_CERT_FILE": "/etc/ssl/certs/ca-bundle.crt",
        })
      '';
    };
  };
}

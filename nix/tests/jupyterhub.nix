{ pkgs, ... }:

let
  keys = import (pkgs.path + "/nixos/tests/ssh-keys.nix") pkgs;
  python = pkgs.python3.withPackages (ps: [ ps.requests ]);
in
{
  name = "jupyterhub-tunnel";

  nodes.server = {
    imports = [ ../modules/jupyterhub.nix ];
    virtualisation.memorySize = 3072;
    programs.fish.enable = true;
    services.openssh.enable = true;
    workstation.jupyterGuests.alice = [ keys.snakeOilEd25519PublicKey ];
    users.users = {
      lostimagination = {
        isNormalUser = true;
        openssh.authorizedKeys.keys = [ keys.snakeOilEd25519PublicKey ];
      };
      alice.password = "vm-only";
      bob = { isNormalUser = true; password = "vm-only"; };
    };
  };

  nodes.client = { };

  testScript = ''
    start_all()
    server.wait_for_unit("sshd.service")
    server.wait_for_unit("jupyterhub.service")
    server.wait_for_open_port(8000)
    client.wait_for_unit("multi-user.target")
    client.fail("curl -fsS --connect-timeout 3 http://server:8000/hub/login")
    server.succeed("ss -lnt | grep '127.0.0.1:8000'")
    server.fail("su - alice -c 'ls /home/lostimagination'")
    client.succeed("install -m 600 ${keys.snakeOilEd25519PrivateKey} /tmp/test-key")
    # The driver owns stdin. The tunnel is deliberately limited to our IPv4 LAN.
    ssh = "ssh -n4 -o BatchMode=yes -o StrictHostKeyChecking=accept-new -i /tmp/test-key"
    client.succeed(ssh + " lostimagination@server true")
    client.succeed(ssh + " -fN -o ExitOnForwardFailure=yes -L 127.0.0.1:8000:127.0.0.1:8000 alice@server >&/tmp/tunnel.log")
    client.wait_until_succeeds("curl -fsS http://127.0.0.1:8000/hub/login")
    client.fail(ssh + " alice@server true")
    client.fail(ssh + " -W 127.0.0.1:22 alice@server")
    client.succeed("${python}/bin/python ${./login.py}")
    server.wait_for_unit("jupyter-alice-singleuser.service")
    server.succeed("systemctl show jupyter-alice-singleuser -p NoNewPrivileges | grep '=yes'")
  '';
}

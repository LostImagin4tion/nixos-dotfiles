# NixOS

Run all commands from the repository root. [Build and apply](../../../README.md#build-and-apply) · [Update and roll back](../../README.md#update-and-roll-back)

[default.nix](default.nix) defines the workstation's hardware, boot and guests.
Everything else is in [modules/nixos](../../modules/nixos/).
The [audit](AUDIT.md) lists open questions.
`./nix/switch.sh nixos test` applies changes until the next reboot, and
`./nix/switch.sh nixos boot` prepares them for the next boot.
After logging in, create the [Zen profile](../../../zen/README.md#first-launch-on-nixos),
set up [Dotter](../../../.dotter/README.md) and check [Hyprland](../../../hypr/README.md).

## JupyterHub

The [Hub](http://127.0.0.1:28473) listens only on the local address.
To reach it from a Mac, keep an SSH tunnel open and sign in to the Hub with your NixOS login and password.

```sh
ssh -N -i ~/.ssh/nixos-home-pc -o IdentitiesOnly=yes -o ExitOnForwardFailure=yes \
  -L 127.0.0.1:28473:127.0.0.1:28473 lostimagination@192.168.1.34
```

The owner's keys are set in [users.nix](../../modules/nixos/users.nix). For a guest, use their
login and key path. [Guest access](../../modules/nixos/jupyterhub.nix) over SSH is limited
to a tunnel from `192.168.1.0/24` to the Hub. In JupyterLab, a guest can run code on the workstation.

- To grant access, add the user name and a list of public keys to
  [`workstation.jupyterGuests`](default.nix), apply the profile and set a password with `sudo passwd <name>`.
- To revoke access, stop the guest's server and sessions, lock the password, remove the entry
  and apply the profile. Check for remaining accounts and SSH keys.

## Python kernel with CUDA

In the JupyterLab terminal, create an environment and register the kernel.

```sh
uv init --bare --vcs none --python 3.12 ~/notebooks/example
cd ~/notebooks/example
uv add --dev ipykernel
uv add numpy torch
uv run python -m ipykernel install --user --name example --display-name "Python 3.12 (example)"
```

In the selected kernel, run `import torch` and check `torch.cuda.is_available()`.
To restore the environment, use `uv sync --locked`.
After moving the project, register the kernel again.

test:
  nixos-rebuild test --sudo --flake ".#yaksis-thinkbook-desktop"

switch:
  nixos-rebuild switch --sudo --flake ".#yaksis-thinkbook-desktop"

update:
  nix flake update
  jj split -B @ flake.lock -m "[update] $(date +%Y%m%d) update"

switch-ppflight target-host:
  NIX_SSHOPTS='-p 22112' nixos-rebuild switch --flake .#ppflight --target-host {{target-host}}

switch-yunyoo target-host:
  NIX_SSHOPTS='-p 22112' nixos-rebuild switch --flake .#yunyoo --target-host {{target-host}}

fmt:
  nix fmt .

gc:
  nix-collect-garbage --delete-older-than 20d
  sudo nix-collect-garbage --delete-older-than 20d

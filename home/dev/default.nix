{...}: {
  imports = [
    ./ansible.nix
    ./elixir.nix
    ./git.nix
    ./go.nix
    ./k8s.nix
    ./nix.nix
    ./node.nix
    ./podman.nix
    ./python.nix
    ./rust.nix
    ./ssh.nix
    ./tools.nix
  ];
  home.sessionPath = ["$HOME/.local/bin"];
}

{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
        agru = pkgs.agru.overrideAttrs (finalAttrs: previousAttrs: {
          # The nixpkgs build has no version stamp, and `just update -u` checks `agru -v`.
          postPatch = (previousAttrs.postPatch or "") + ''
            substituteInPlace cmd/agru/main.go \
              --replace-fail 'kit.Version("", "")' 'kit.Version("", "", "v${finalAttrs.version}")'
          '';
        });
      in
      with pkgs;
      {
        devShells.default = mkShell {
          buildInputs = [
            just
            mise
            ansible
            agru
            # bin/ansible-python.sh runs our scripts with the interpreter behind Ansible,
            # which on Nix does not see Ansible's own dependencies (such as PyYAML)
            python3Packages.pyyaml
          ];
          shellHook = ''
            echo "$(ansible --version)"
          '';
        };
      }
    );
}

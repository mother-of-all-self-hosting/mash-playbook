{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    agru-src = {
      url = "github:etkecc/agru/v0.4.1";
      flake = false;
    };
  };
  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      agru-src,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
        agru = pkgs.buildGo126Module rec {
          pname = "agru";
          version = "0.4.1";
          src = agru-src;
          vendorHash = null;
          # Ensure version reporting is correct
          postPatch = ''
            substituteInPlace cmd/agru/main.go \
              --replace-fail 'kit.Version("", "")' 'kit.Version("", "", "v${version}")'
          '';
        };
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

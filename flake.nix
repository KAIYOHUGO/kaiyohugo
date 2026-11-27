{
  description = "Astuin";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    tola.url = "github:tola-rs/tola-ssg";
  };

  outputs = inputs @ {flake-parts, ...}:
    flake-parts.lib.mkFlake {inherit inputs;} {
      imports = [
      ];
      systems = ["x86_64-linux"];
      perSystem = {
        inputs',
        pkgs,
        ...
      }: {
        devShells.default = with pkgs;
          mkShell {
            buildInputs = [
            ];
            nativeBuildInputs = [
              inputs'.tola.packages.default
              wrangler
            ];
          };
      };
      flake = {
        nixConfig = {
          extra-substituters = [
            "https://tola.cachix.org"
          ];
          extra-trusted-public-keys = [
            "tola.cachix.org-1:5hMwVpNfWcOlq0MyYuU9QOoNr6bRcRzXBMt/Ua2NbgA="
          ];
        };
      };
    };
}

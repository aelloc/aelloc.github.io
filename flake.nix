{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    fp.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs @ {fp, ...}:
    fp.lib.mkFlake {inherit inputs;} {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];

      perSystem = {pkgs, ...}: {
        formatter.default = pkgs.alejandra;

        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            nodejs
            pnpm
            alejandra
          ];

          shellHook = ''
            echo "Welcome to your flake-parts devshell!"
          '';
        };
      };
    };
}

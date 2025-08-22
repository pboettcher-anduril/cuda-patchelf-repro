{
  description = "Reproduction of CUDA failure";

  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:NixOS/nixpkgs";
    nixpkgs.flake = false;
    nixpkgs-working.url = "github:NixOS/nixpkgs?ref=24.11";
    nixpkgs-working.flake = false;
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-working,
      flake-utils,
    }@flakeInputs:
    let
      supported-systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    flake-utils.lib.eachSystem supported-systems (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            allowUnfree = true;
            cudaSupport = true;
            cudaCapabilities = [
              "8.0"
              "8.6"
            ];
          };
        };

        pkgs-working = import nixpkgs-working {
          inherit system;
          config = {
            allowUnfree = true;
            cudaSupport = true;
            cudaCapabilities = [
              "8.0"
              "8.6"
            ];
          };
        };

        cuda-symbol-test = pkgs.callPackage ./package.nix {
        };
        cuda-symbol-test-working = pkgs-working.callPackage ./package.nix {
        };

      in
      {
        packages = {
          default = cuda-symbol-test;
          working = cuda-symbol-test-working;
        };
        formatter = pkgs.nixfmt-rfc-style;
      }
    );
}

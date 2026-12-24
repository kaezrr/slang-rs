{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          # Rust
          cargo
          rustc
          rust-analyzer
          rustfmt
          clippy

          rustPlatform.bindgenHook
          shader-slang
        ];

        env.SLANG_DIR = "${pkgs.shader-slang.dev}";
      };
    };
}

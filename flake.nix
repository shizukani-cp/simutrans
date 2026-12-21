{
  description = "Simutrans development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        nativeBuildInputs = with pkgs; [
          cmake
          ninja
          pkg-config
          gcc
          gdb
        ];

        buildInputs = with pkgs; [
          zlib
          bzip2
          libpng
          zstd
          SDL2
          freetype
          fontconfig
        ];
      };
    };
}

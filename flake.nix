{
  description = "Build environment for Fernez UMD thesis";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }: {
    devShells = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system:
      let
        pkgs = import nixpkgs { inherit system; };
        tex = pkgs.texliveSmall.withPackages (ps: with ps; [
          latexmk
          collection-latexextra
          collection-fontsrecommended
          pgf
          tikz-feynman
          was
          courier
          mciteplus
          lstaddons
        ]);
      in {
        default = pkgs.mkShell {
          packages = [ tex ];
        };
      });
  };
}
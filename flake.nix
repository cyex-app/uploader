{
  description = "Cyex Uploader";

  inputs.nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      uploader = pkgs.callPackage ./nix/package.nix { };
    in
    {
      packages.${system}.default = uploader;
      checks.${system}.package = uploader;

      devShells.${system}.default = pkgs.mkShell {
        inputsFrom = [ uploader ];
        packages = with pkgs; [
          cargo
          rustc
          clippy
          rustfmt
        ];
      };
    };
}

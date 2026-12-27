{
  description = "Otázky ke zkouškám 2026/27";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      # Stejné prostředí používá i GitHub Actions, verze Huga je tak všude shodná.
      devShells.${system}.default = pkgs.mkShellNoCC {
        packages = [ pkgs.hugo ];
      };
    };
}

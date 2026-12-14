{
  description = "Home Assistant custom component: Media Player Template";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      # pkgs.home-assistant-custom-components.media_player_template
      overlays.default = final: prev: {
        home-assistant-custom-components = prev.home-assistant-custom-components // {
          media_player_template = final.callPackage ./nix/package.nix { };
        };
      };

      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          media_player_template = pkgs.callPackage ./nix/package.nix { };
          default = self.packages.${system}.media_player_template;
        }
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
    };
}

{ inputs, config, ... }:
{
  config.flake.lib.overlays = [
    inputs.fenix.overlays.default
    (final: _: {
      flake-util = {
        mkToolchain = final.callPackage ../packages/mkToolchain.nix { };
        craneLib = inputs.crane.mkLib final;
      };
    })
  ];
  config.perSystem =
    { system, ... }:
    {
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system;
        inherit (config.flake.lib) overlays;
      };
    };
}

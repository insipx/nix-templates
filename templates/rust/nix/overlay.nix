{ inputs, config, ... }:
{
  config.flake.lib.overlays = [
    inputs.fenix.overlays.default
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

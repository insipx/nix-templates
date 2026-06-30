_:
let
  shell =
    {
      stdenv,
      darwin,
      lib,
      fenix,
      pkg-config,
      hello,
      mkShell,
    }:

    let
      inherit (stdenv) isDarwin;
      rust-toolchain = fenix.complete.withComponents [
        "rustc"
        "cargo"
        "rust-src"
      ];

    in
    mkShell {
      nativeBuildInputs = [ pkg-config ];
      buildInputs = [
        rust-toolchain
        fenix.rust-analyzer
        hello
      ]
      ++ lib.optionals isDarwin [
        darwin.cctools
      ];
    };
in
{
  config.perSystem =
    { pkgs, ... }:
    {
      devShells.default = pkgs.callPackage shell { };
    };
}

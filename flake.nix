{
  description = "A Collection of Personal Nix Flake Templates";

  outputs =
    { self, ... }:
    {
      templates = {
        rust = {
          path = ./templates/rust;
          description = "A rust template with fenix and dendritic setup.";
        };
        defaultTemplate = self.templates.trivial;
      };
    };
}

{
  description = "Nix rime configuration flake";
  outputs = _inputs: {
    homeModules.default = import ./src/rime.nix;
    patchUtils = import ./src/utils.nix;
  };
}

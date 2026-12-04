{
  description = "ord-ai-n";

  # Inputs are pinned by tack: .tack/pins.toml declares them, .tack/pins.lock.json
  # locks them. `tack look` shows what's newer upstream, `tack update` bumps.
  outputs = { self, ... }@args:
    let
      inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
      inherit (inputs) nixpkgs;

      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [ ];
        };
      });
    };
}

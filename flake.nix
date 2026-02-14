{
  description = "Clash project using official upstream overlays";

  inputs = {
    clash-compiler.url = "github:clash-lang/clash-compiler";
    nixpkgs.follows = "clash-compiler/nixpkgs";
    utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, clash-compiler, utils }:
    utils.lib.eachDefaultSystem (system:
      let
        # 1. Use the nixpkgs and overlays provided by the clash-compiler flake
        pkgs = import nixpkgs {
          inherit system;
          # This pulls in the official clash fixes for haskell packages
          overlays = [ clash-compiler.overlays.default ];
          config.allowBroken = true;
        };

        # 2. Use the clash-optimized haskell package set
        # The clash-compiler repo usually targets a specific GHC version
        haskellPkgs = pkgs.haskellPackages; 

        # 3. Create our bundled GHC
        myGhc = haskellPkgs.ghcWithPackages (p: [
          p.clash-prelude
          p.ghc-typelits-natnormalise
          p.ghc-typelits-extra
          p.ghc-typelits-knownnat
        ]);
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            # The clash binary itself
            clash-compiler.packages.${system}.clash-ghc
            myGhc
            haskellPkgs.cabal-install
            haskellPkgs.haskell-language-server
            haskellPkgs.implicit-hie
          ];

          shellHook = ''
            export TERM=xterm-256color
            export PATH="${myGhc}/bin:$PATH"
            echo "--- Clash Environment Loaded via Official Overlays ---"
            clash --version
          '';
        };
      });
}

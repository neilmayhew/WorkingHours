{
  description = "Compute the number of working hours in a given period";

  inputs = { flake-utils.url = "github:numtide/flake-utils"; };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      with import nixpkgs { inherit system; };
      {
        packages =
          lib.attrsets.mapAttrs
            (_: compiler: compiler.callCabal2nix "" ./. { })
            (haskell.packages // { default = haskellPackages; });
        devShells =
          lib.attrsets.mapAttrs
            (_: p: p.env or p)
            self.packages.${system};
      }
    );
}

{
  description = "So basically... dev environment. Yes.";

  inputs.nixpkgs.url = "github:NixOs/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
  let

    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};

  in {

    devShells.${system} = {

      default = pkgs.mkShell {
        packages = [
          pkgs.nodejs_22
          pkgs.pnpm
          pkgs.typescript-language-server
        ];

      };
    };
  };
}

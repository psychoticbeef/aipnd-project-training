{
  description = "AIPND Project - PyTorch Image Classifier";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            allowUnfree = true;
            cudaSupport = true;
          };
        };

        python = pkgs.python312;
        pythonPkgs = python.pkgs;
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            (python.withPackages (ps: with ps; [
              torch
              torchvision
              numpy
              matplotlib
              pillow
              jupyter
              notebook
              ipykernel
              ipywidgets
            ]))
          ];

          shellHook = ''
            echo "AIPND Project dev environment loaded"
            echo "Python: $(python --version)"
            echo "PyTorch available - run 'jupyter notebook' to start"
          '';
        };
      });
}

{ inputs, username, ... }:

# generator: each hosts/<name>.nix registers nixosModules.<name>,
# here they get turned into nixosConfigurations

let
  hosts = [ "kyouko" ];

  mkHost =
    name:
    inputs.nixpkgs-patcher.lib.nixosSystem {
      specialArgs = inputs // {
        inherit inputs username;
      };
      modules = [ inputs.self.nixosModules.${name} ];
    };
in
{
  flake-file.inputs.nixpkgs-patcher = { ... }: {
    url = "github:gepbird/nixpkgs-patcher";
  };

  flake.nixosConfigurations = builtins.listToAttrs (
    map (name: {
      inherit name;
      value = mkHost name;
    }) hosts
  );
}

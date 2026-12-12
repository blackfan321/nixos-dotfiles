{ inputs, username, ... }:

# генератор: каждый hosts/<name>.nix регистрирует nixosModules.<name>,
# здесь они превращаются в nixosConfigurations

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
  flake-file.inputs.nixpkgs-patcher.url = "github:gepbird/nixpkgs-patcher";
  flake.nixosConfigurations = builtins.listToAttrs (
    map (name: {
      inherit name;
      value = mkHost name;
    }) hosts
  );
}

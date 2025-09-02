{
  description = "Elixir development environment";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    systems.url = "github:nix-systems/default";
    flake-utils = {
      url = "github:numtide/flake-utils";
      inputs.systems.follows = "systems";
    };
    base-template = {
      url = "github:alt-ios/dotfiles?dir=nix-templates/base";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.systems.follows = "systems";
      inputs.flake-utils.follows = "flake-utils";
    };
    process-compose-flake.url = "github:Platonic-Systems/process-compose-flake";
    services-flake.url = "github:juspay/services-flake";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {inherit inputs;} {
      systems = import inputs.systems;

      imports = [
        inputs.process-compose-flake.flakeModule
      ];

      perSystem = {
        system,
        pkgs,
        ...
      }: {
        devShells.default = inputs.base-template.lib.${system}.makeDevShell {
          extraPackages = with pkgs; [
            elixir_1_18
            elixir_ls
          ];
          extraEnvVars = {
            ERL_AFLAGS = "-kernel shell_history enabled";
          };
        };

        process-compose."pg" = {
          imports = [
            inputs.services-flake.processComposeModules.default
          ];

          cli.options.no-server = false;

          services.postgres."pg1" = {
            enable = true;
            # initialDatabases = [
            #   {
            #     name = "dev";
            #   }
            # ];
            settings = {
              port = 5432;
            };
            initialScript.before = ''
              CREATE USER postgres WITH PASSWORD 'postgres' SUPERUSER;
            '';
          };
        };
      };
    };
}

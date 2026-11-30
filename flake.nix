{
  description = "Kentaro1043's home-manager configuration";

  inputs = {
    # Nixpkgs
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-wivrn.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-darwin.url = "github:nixos/nixpkgs/nixpkgs-26.05-darwin";
    nixpkgs-darwin-unstable.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    # for uhd
    nixpkgs-fix-uhd.url = "github:nixos/nixpkgs/4199f186ecc15a2a56db94152f855606728aeace";
    # for dump1090-fa
    nixpkgs-fix-dump1090.url = "github:nixos/nixpkgs/9318efde7bb08b14d3e45f0ddc9fe4df8f936ad5";

    # Home manager
    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # nix-darwin
    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs-darwin";

    # Determine Nix
    determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/3";

    # sops-nix
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    # nixvim
    nixvim.url = "github:nix-community/nixvim/nixos-26.05";

    # nix-vscode-extensions
    nix-vscode-extensions.url = "github:nix-community/nix-vscode-extensions";

    # llm-agents
    llm-agents.url = "github:numtide/llm-agents.nix";

    # herdr
    herdr.url = "github:herdrdev/herdr/v0.9.5";

    agent-skills.url = "github:Kyure-A/agent-skills-nix";
    agent-skills.inputs.nixpkgs.follows = "nixpkgs";

    vercel-skills = {
      url = "github:vercel-labs/skills";
      flake = false;
    };

    remotion-skills = {
      url = "github:remotion-dev/skills";
      flake = false;
    };

    orca-skills = {
      url = "github:stablyai/orca";
      flake = false;
    };

    mattpocock-skills = {
      url = "github:mattpocock/skills";
      flake = false;
    };

    # Codex skills
    codex-skills = {
      url = "github:openai/skills";
      flake = false;
    };

    yomiyasu = {
      url = "github:nanaism/yomiyasu/v3.1.0";
      flake = false;
    };

    # mdx-cli
    mdx-cli = {
      url = "github:aida0710/mdx-cli/v2.4.0";
      flake = false;
    };

    # cua
    cua.url = "github:trycua/cua";

    # hermes-agent
    hermes-agent.url = "github:NousResearch/hermes-agent/v0.23.1";

    # mise
    mise.url = "github:jdx/mise";
    mise.inputs.nixpkgs.follows = "nixpkgs-unstable";

    # zen-browser
    zen-browser.url = "github:youwen5/zen-browser-flake";
    zen-browser.inputs.nixpkgs.follows = "nixpkgs";
  };

  nixConfig = {
    extra-substituters = [
      "https://cache.numtide.com"
      "https://hermes-agent.cachix.org"
    ];
    extra-trusted-public-keys = [
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
      "hermes-agent.cachix.org-1:jN3pjR50Mxi4SESKC/FIMNM6/LCosvPk2VUwzVvebzU="
    ];
  };

  outputs = {
    self,
    nixpkgs,
    nixpkgs-darwin,
    home-manager,
    nix-darwin,
    determinate,
    sops-nix,
    nixvim,
    nix-vscode-extensions,
    llm-agents,
    zen-browser,
    ...
  } @ inputs: let
    inherit (self) outputs;
    systems = [
      "x86_64-linux"
      "aarch64-darwin"
    ];
    forAllSystems = nixpkgs.lib.genAttrs systems;
  in {
    formatter = forAllSystems (system: let
      pkgs =
        if nixpkgs.lib.hasSuffix "-darwin" system
        then nixpkgs-darwin
        else nixpkgs;
    in
      pkgs.legacyPackages.${system}.alejandra);

    overlays = import ./overlays {inherit inputs;};

    homeConfigurations = {
      "kentaro@kentaro-desktop" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        extraSpecialArgs = {
          inherit inputs outputs nix-vscode-extensions llm-agents;
          username = "kentaro";
        };
        modules = [
          inputs.agent-skills.homeManagerModules.default
          sops-nix.homeManagerModules.sops
          nixvim.homeModules.nixvim
          ./home-manager/home.nix
        ];
      };

      "kentaro@kentaro-mac" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs-darwin.legacyPackages.aarch64-darwin;
        extraSpecialArgs = {
          inherit inputs outputs nix-vscode-extensions llm-agents;
          username = "kentaro";
        };
        modules = [
          inputs.agent-skills.homeManagerModules.default
          sops-nix.homeManagerModules.sops
          nixvim.homeModules.nixvim
          ./home-manager/home.nix
        ];
      };

      "intern600@kentaro-hatena" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs-darwin.legacyPackages.aarch64-darwin;
        extraSpecialArgs = {
          inherit inputs outputs nix-vscode-extensions llm-agents;
          username = "intern600";
        };
        modules = [
          inputs.agent-skills.homeManagerModules.default
          sops-nix.homeManagerModules.sops
          nixvim.homeModules.nixvim
          ./home-manager/home.nix
        ];
      };
    };

    darwinConfigurations."kentaro@kentaro-mac" = nix-darwin.lib.darwinSystem {
      pkgs = import nixpkgs-darwin {
        system = "aarch64-darwin";
        overlays = [outputs.overlays.unstable-packages];
      };
      specialArgs = {inherit inputs;};
      modules = [
        determinate.darwinModules.default
        ./nix-darwin
      ];
    };

    nixosConfigurations = {
      "kentaro@kentaro-desktop" = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {inherit inputs outputs;};
        modules = [
          ./nixos/kentaro-desktop/configuration.nix
        ];
      };
    };
  };
}

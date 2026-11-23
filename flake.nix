{
  description = "A very basic flake";
  
  inputs = {
  nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
  
  opencode.url = "github:GutMutCode/opencode-nix";

  tg-ws-proxy = {
     url = "github:dmfrpro/tg-ws-proxy-flake";
     inputs.nixpkgs.follows = "nixpkgs";
  };  

  caelestia-shell = {
    url = "github:caelestia-dots/shell";
    inputs.nixpkgs.follows = "nixpkgs-unstable";
    inputs.quickshell.follows = "quickshell";
  };

  spicetify-nix = {
    url = "github:Gerg-L/spicetify-nix";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  quickshell = {
    url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";
    inputs.nixpkgs.follows = "nixpkgs-unstable";
  };
  
  home-manager = {
    url = "github:nix-community/home-manager/release-26.05";
    inputs.nixpkgs.follows = "nixpkgs";
  };
  prismlauncher = {
    url = "github:Diegiwg/PrismLauncher-Cracked";
  };

};
 
  outputs = { self, nixpkgs, nixpkgs-unstable, quickshell, home-manager, caelestia-shell, spicetify-nix, prismlauncher, tg-ws-proxy, opencode, ... }@inputs:
  let
    system = "x86_64-linux";
    spicePkgs = spicetify-nix.legacyPackages.${system};
    qsPkg = quickshell.packages.${system}.default;
    pkgs-unstable = import nixpkgs-unstable {
        inherit system;
	config.allowUnfree = true;
    };
  in {
    nixosConfigurations.flozz-nixos = nixpkgs.lib.nixosSystem {
      inherit system;
       specialArgs = { inherit pkgs-unstable inputs; };
       modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
        tg-ws-proxy.nixosModules.tg-ws-proxy
        {
	  nixpkgs.overlays = [ opencode.overlays.default ];          

          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.backupFileExtension = "backup";
	  home-manager.users.flozz = import ./home-manager/home.nix;
        }

        ({ pkgs, ... }: {
          nixpkgs.config.allowUnfree = true;
          environment.systemPackages = [
            caelestia-shell.packages.${system}.with-cli
	    qsPkg
	    prismlauncher.packages.${system}.prismlauncher
	    pkgs.opencode
          ];

          imports = [
            spicetify-nix.nixosModules.spicetify
          ];

          programs.spicetify = {
            enable = true;
            enabledExtensions = with spicePkgs.extensions; [
              adblockify
              hidePodcasts
              fullScreen
              beautifulLyrics
              shuffle
            ];
            theme = spicePkgs.themes.catppuccin;
            colorScheme = "mocha";
          };
        })
      ];
    };
  };
}

{
	description = "NixOS Core Flake";

	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
		#/ AI Start
		# TEMP: workaround for containers/crun#2466 (crun 1.31 exec EACCES) — remove once fixed upstream
		nixpkgs-temp.url = "github:NixOS/nixpkgs/nixos-26.05";
		#\ AI End

		disko.url = "github:nix-community/disko/master";
		nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=v0.8.0";
		home-manager.url = "github:nix-community/home-manager/release-26.11";
		home-manager.inputs.nixpkgs.follows = "nixpkgs";
		scopebuddy.url = "github:OpenGamingCollective/ScopeBuddy";
	};

	outputs = { self, nixpkgs, nix-flatpak, home-manager, ... } @ inputs:
	{
		nixosConfigurations = {
			Carracosta = nixpkgs.lib.nixosSystem {
				specialArgs = {inherit inputs;};
				modules = [
					nix-flatpak.nixosModules.nix-flatpak
					home-manager.nixosModules.home-manager
					
					./home/home-configuration.nix
					./system/nixos-configuration.nix
				];
			};	
		};
	};
}

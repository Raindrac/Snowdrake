{ inputs, ... }:

{
	home-manager = {
		useGlobalPkgs = true;
		useUserPackages = true;
		
		extraSpecialArgs = {
			inherit inputs;
		};
		
		sharedModules = [
			inputs.nix-flatpak.homeManagerModules.nix-flatpak
			./shell.nix
			./dotfiles.nix
			./shared-dconf.nix
			./hidden-icons.nix
			./systemd-units.nix
		];
		
		users = {
			Raindrop = import ./raindrop/raindrop.nix;
			Gaming = import ./gamemode/gamemode.nix;
		};
	};
}

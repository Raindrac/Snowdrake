{ inputs, ... }:

{
	home-manager = {
		useGlobalPkgs = true;
		useUserPackages = true;
		
		extraSpecialArgs = {
			inherit inputs;
		};
		
		sharedModules = [
			./shell.nix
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

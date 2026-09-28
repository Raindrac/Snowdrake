{
 	imports = [
 		./dconf-gamemode.nix
 		./packages-gamemode.nix
	];

	home.username = "Gaming";
	home.homeDirectory = "/home/Gaming";
	home.stateVersion = "26.05"; # Don't touch this unless necessary
}

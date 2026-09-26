{ config, lib, pkgs, ... }:

with lib.hm.gvariant;
{
 	imports = [
 		./dconf.nix
	];

	home.username = "Gaming";
	home.homeDirectory = "/home/Gaming";
	home.stateVersion = "26.05"; # Don't touch this unless necessary
	
	home.packages = with pkgs; [
		steam gamescope mangohud protonplus
	];
}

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
		(steam.override {
			extraArgs = "-pipewire";
			extraProfile = ''
			export LD_PRELOAD="${pkgs.pkgsi686Linux.extest}/lib/libextest.so:$LD_PRELOAD"
			'';
		})
		gamescope mangohud protonplus
	];
}

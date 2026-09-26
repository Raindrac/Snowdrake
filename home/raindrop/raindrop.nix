{ config, lib, pkgs, ... }:

with lib.hm.gvariant;
{
 	imports = [
 		./dconf.nix
	];
	
	home.username = "Raindrop";
	home.homeDirectory = "/home/Raindrop";
	home.stateVersion = "26.05"; # Don't touch this unless necessary

	home.packages = with pkgs; [
		gnomeExtensions.night-theme-switcher
		gnomeExtensions.hot-edge
		gnomeExtensions.rounded-window-corners-reborn
	];
	
	services = {
		rescrobbled = {
			enable = true;
		};
	};
	
	xdg.desktopEntries = {
		cups = {
			name = "Manage Printing";
			genericName = "Manage Printing";
			comment = "CUPS Web Interface";
			icon = "cups";
			type = "Application";
			exec = "xdg-open http://localhost:631/";
			noDisplay = true;
			terminal = false;
			startupNotify = false;
		};
		nixos-manual = {
			name = "NixOS Manual";
			genericName = "System Manual";
			comment = "View NixOS documentation in a web browser";
			icon = "nix-snowflake";
			type = "Application";
			exec = "nixos-help";
			noDisplay = true;
		};
	};
}

{ config, lib, pkgs, ... }:

with lib.hm.gvariant;
{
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

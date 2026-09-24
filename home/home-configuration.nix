{ config, lib, pkgs, ... }:

with lib.hm.gvariant;
{
	home.username = "Raindrop";
	home.homeDirectory = "/home/Raindrop";
	home.stateVersion = "26.05";

#----- GNOME DCONF CONFIGURATION
	dconf.settings = {
		"org/gnome/desktop/interface" = {
			font-antialiasing = "rgba";
			font-hinting = "medium";
			cursor-size = 32;
		};
		"org/gnome/desktop/peripherals/mouse" = {
			natural-scroll = true;
		};
		"org/gnome/nautilus/preferences" = {
			click-policy = "single";
			show-create-link = true;
			show-delete-permanently = true;
		};
		"org/gnome/shell" = {
			always-show-log-out = true;
		};
	};
	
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
	
	programs = {
		zsh = {
			enable = true;
			initContent = ''
				eval "$(starship init zsh)"
				
				autoload -Uz _correct_filename
				autoload -Uz _complete
				autoload -Uz _expand_alias
				
				bindkey $'\e[1;5D' backward-word   # Ctrl-Left
				bindkey $'\e[1;5C' forward-word    # Ctrl-Right
				bindkey $'\e[1;2D' vi-backward-blank-word   # Shift-Left
				bindkey $'\e[1;2C' vi-forward-blank-word    # Shift-Right
			'';
		};
	};
}

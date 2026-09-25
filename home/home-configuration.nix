{ config, lib, pkgs, ... }:

with lib.hm.gvariant;
{
	home.username = "Raindrop";
	home.homeDirectory = "/home/Raindrop";
	home.stateVersion = "26.05"; # Don't touch this unless necessary

#----- DCONF CONFIGURATION
	dconf.settings = {
		#-- GNOME
		"org/gnome/desktop/interface" = {
			font-antialiasing = "rgba";
			font-hinting = "medium";
			clock-format = "12h";
			cursor-size = 32;
			enable-hot-corners = false;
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
		"org/gnome/system/location" = {
			enabled = true;
		};
		"org/gnome/TextEditor" = {
			restore-session = true;
			tab-width = 4;
		};
		
		#-- Extensions
		"org/gnome/shell/extensions/nightthemeswitcher/commands" = {
			enabled = true;
			sunrise = "gsettings set org.gnome.desktop.interface cursor-theme 'Bibata-Modern-Classic'";
			sunset = "gsettings set org.gnome.desktop.interface cursor-theme 'Bibata-Modern-Ice'";
		};
		"org/gnome/shell/extensions/nightthemeswitcher/time" = {
			manual-schedule = false;
		};
		"org/gnome/shell/extensions/medialine" = {
			max-text-width = 450;
			panel-index = 2;
			panel-position = "left";
		};
		"org/gnome/shell/extensions/vitals" = {
			hot-sensors = [ "_memory_usage_" "_processor_usage_" "__temperature_max__" ];
		};
		"org/gnome/shell/extensions/weatherornot" = {
			position = "left";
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
		atuin = {
			enable = true;
		};
	};
}

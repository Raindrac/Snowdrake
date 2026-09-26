{ config, lib, pkgs, ... }:

with lib.hm.gvariant;
{
	dconf.settings = {
#----- GNOME CONFIGURATION
		"org/gnome/desktop/interface" = {
			font-antialiasing = "rgba";
			font-hinting = "medium";
			clock-format = "12h";
			icon-theme = "MoreWaita";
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
			discover-settings = true;
			highlight-current-line = true;
			indent-width = -1;
			restore-session = false;
			right-margin-position = 100;
			show-line-numbers = true;
			show-right-margin = true;
			tab-width = 4;
		};
		
#----- EXTENSION CONFIGURATION
		"org/gnome/shell/extensions/Logo-menu" = {
			hide-forcequit = true;
			menu-button-icon-image = 23;
			menu-button-system-monitor = "resources";
			menu-button-terminal = "ghostty";
			symbolic-icon = true;
		};
		"org/gnome/shell/extensions/medialine" = {
			max-text-width = 450;
			panel-index = 4;
			panel-position = "left";
		};
		"org/gnome/shell/extensions/vitals" = {
			hot-sensors = [ "_memory_usage_" "_processor_usage_" "__temperature_max__" ];
			fixed-widths = false;
		};
		"org/gnome/shell/extensions/weatherornot" = {
			position = "left";
		};
	};
}

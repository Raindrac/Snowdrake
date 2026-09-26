{ config, lib, pkgs, ... }:

with lib.hm.gvariant;
{
	dconf.settings = {
#----- GNOME CONFIGURATION
		"org/gnome/desktop/interface" = {
			cursor-theme = "Bibata-Modern-Ice";
			color-scheme = "prefer-dark";
		};
		"org/gnome/settings-daemon/plugins/power" = {
			sleep-inactive-ac-type = "nothing";
		};
		"org/gnome/desktop/screensaver" = {
			lock-enabled = false;
		};
#----- EXTENSION CONFIGURATION
# Nothing
	};
}

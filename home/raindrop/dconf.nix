# THIS ONE IS RAINDROP

{ config, lib, pkgs, ... }:

with lib.hm.gvariant;
{
	dconf.settings = {
#----- GNOME CONFIGURATION
# Nothing

#----- EXTENSION CONFIGURATION
		"org/gnome/shell/extensions/nightthemeswitcher/commands" = {
			enabled = true;
			sunrise = "gsettings set org.gnome.desktop.interface cursor-theme 'Bibata-Modern-Classic'";
			sunset = "gsettings set org.gnome.desktop.interface cursor-theme 'Bibata-Modern-Ice'";
		};
		"org/gnome/shell/extensions/nightthemeswitcher/time" = {
			manual-schedule = false;
		};
	};
}

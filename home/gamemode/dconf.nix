{ config, lib, pkgs, ... }:

with lib.hm.gvariant;
{
	dconf.settings = {
#----- GNOME CONFIGURATION
		"org/gnome/desktop/interface" = {
			cursor-theme = "Bibata-Modern-Ice";
			color-scheme = "prefer-dark";
		};

#----- EXTENSION CONFIGURATION
# Nothing
	};
}

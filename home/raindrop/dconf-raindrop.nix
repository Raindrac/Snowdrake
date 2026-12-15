{
	dconf.settings = {
#----- GNOME CONFIGURATION
# Nothing

#----- EXTENSION CONFIGURATION
		"org/gnome/shell" = {
			enabled-extensions = [
				"hotedge@jonathan.jdoda.ca"
				"nightthemeswitcher@romainvigier.fr"
				"panel-corners@aunetx"
				"rounded-window-corners@fxgn"
				"weatherornot@somepaulo.github.io"
				"caffeine@patapon.info"
				"Vitals@CoreCoding.com"
				"logomenu@aryan_k"
				"medialine@funinkina.co.in"
				"mosaicwm@cleomenezesjr.github.io"
			];
		};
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

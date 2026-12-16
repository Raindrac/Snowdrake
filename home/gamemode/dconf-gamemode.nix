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
		"org/gnome/shell" = {
			enabled-extensions = [
				"panel-corners@aunetx"
				"weatherornot@somepaulo.github.io"
				"caffeine@patapon.info"
				"Vitals@CoreCoding.com"
				"logomenu@aryan_k"
				"medialine@funinkina.co.in"
				"no-overview@fthx"
			];
			disable-user-extensions = false;
		};
	};
}

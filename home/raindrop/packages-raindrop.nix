{ pkgs, ... }:

{
	home.packages = with pkgs; [
		gnomeExtensions.night-theme-switcher
		gnomeExtensions.hot-edge
		gnomeExtensions.rounded-window-corners-reborn
	];
	
	services = {
		rescrobbled = {
			enable = true;
		};
		
		flatpak = {
			uninstallUnmanaged = true;
			packages = [
				"io.github.alainm23.planify"
				"com.github.neithern.g4music"
				"de.schmidhuberj.tubefeeder"
				"app.drey.EarTag"
				"space.f1nn.chorus"
				"com.github.qarmin.czkawka"
				"com.github.huluti.Curtail"
				"org.gnome.gitlab.YaLTeR.Identity"
				"io.gitlab.adhami3310.Converter"
				"org.gnome.gitlab.somas.Apostrophe"
				"org.libreoffice.LibreOffice"
				"org.gnome.Boxes"
			];
		};
	};
}

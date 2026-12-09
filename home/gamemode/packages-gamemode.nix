{ pkgs, ... }:

{
	home.packages = with pkgs; [
		gnomeExtensions.no-overview
	];
	
	services = {
		flatpak = {
			uninstallUnmanaged = true;
			packages = [
				"com.github.Matoking.protontricks"
				"io.github.seadve.Kooha"
			];
		};
	};
}

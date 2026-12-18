{ pkgs, ... }:

{
	home.packages = with pkgs; [
		gnomeExtensions.no-overview
		dolphin-emu
		steam-rom-manager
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

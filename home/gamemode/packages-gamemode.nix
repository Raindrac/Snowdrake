{ pkgs, ... }:

{
	home.packages = with pkgs; [
		(steam.override {
			extraArgs = "-pipewire";
			extraProfile = ''
			export LD_PRELOAD="${pkgs.pkgsi686Linux.extest}/lib/libextest.so:$LD_PRELOAD"
			'';
		})
		gamescope mangohud protonplus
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

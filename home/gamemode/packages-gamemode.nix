{ pkgs, ... }:

{
	home.packages = with pkgs; [
		(steam.override {
			extraArgs = "-pipewire";
			# Inject extest into Steam
			#/ AI Start
			extraEnv = {
				LD_PRELOAD = "${pkgs.extest}/lib/libextest.so";
			};
			#\ AI End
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

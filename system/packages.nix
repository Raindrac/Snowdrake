{ pkgs, ... }:

{
	nixpkgs = {
		config.allowUnfree = true;
		#--- TEMPORARY: Workaround for https://github.com/NixOS/nixpkgs/pull/555938
		#/ AI Start
		overlays = [
			(final: prev: {
				nautilus = prev.nautilus.overrideAttrs (old: {
					buildInputs = (old.buildInputs or [ ]) ++ [ final.glycin-loaders ];
				});
			})
		];
		#\ AI End
	};
	
	services = {
		gnome = {
			core-apps.enable = true;
			core-developer-tools.enable = false;
			games.enable = false;
		};
		
		flatpak = {
			enable = true;
			uninstallUnmanaged = true;
			packages = [
				"com.discordapp.Discord"
				"io.github.nokse22.Exhibit"
				"io.github.diegopvlk.Cine"
				"org.gnome.World.Secrets"
				"io.github.mpobaschnig.Vaults"
				"org.gnome.gitlab.YaLTeR.VideoTrimmer"
				"com.github.PintaProject.Pinta"
				"ca.desrt.dconf-editor"
				"io.github.tanaybhomia.Whisp"
				"io.github.wartybix.Constrict"
				"com.github.rafostar.Clapper.Enhancers"
				"com.github.ADBeveridge.Raider"
				"com.github.tchx84.Flatseal"
			];
		};
	};
	
	environment = {
		gnome.excludePackages = with pkgs; [
			gnome-music gnome-connections gnome-system-monitor gnome-console
			gnome-tour yelp
			epiphany showtime seahorse snapshot
		];
		
		systemPackages = with pkgs; [
			#- Applications
			ghostty nautilus-python resources baobab telegram-desktop
			
			#- CLI
			fastfetch tldr starship git zip unzip sl usbutils pciutils smartmontools ffmpeg ripgrep
			
			#- System
			xwayland-satellite

			#- Themes
			morewaita-icon-theme
			
			#- GNOME Extensions
			gnomeExtensions.vitals
			gnomeExtensions.weather-or-not
			gnomeExtensions.panel-corners
			gnomeExtensions.caffeine
			gnomeExtensions.logo-menu
		];
	};

	programs = {
		zsh = {
			enable = true;
			enableCompletion = true;
			syntaxHighlighting.enable = true;
			autosuggestions = {
				enable = true;
				strategy = [ "history" "completion" ];
			};
		};
	};
}

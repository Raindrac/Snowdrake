{ inputs, pkgs, ... }:

{
	nixpkgs = {
		config.allowUnfree = true;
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
				"org.gimp.GIMP"
				"ca.desrt.dconf-editor"
				"io.github.tanaybhomia.Whisp"
				"io.github.wartybix.Constrict"
				"com.github.rafostar.Clapper.Enhancers"
				"com.github.ADBeveridge.Raider"
				"com.github.tchx84.Flatseal"
			];
		};
		
		syncthing = {
			enable = true;
			openDefaultPorts = true;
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
			mutter # Explictly declaring mutter adds gdctl to PATH
			xwayland-satellite

			#- Themes
			morewaita-icon-theme
			
			#- GNOME Extensions
			gnomeExtensions.vitals
			gnomeExtensions.weather-or-not
			gnomeExtensions.panel-corners
			gnomeExtensions.caffeine
			gnomeExtensions.logo-menu
			gnomeExtensions.medialine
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
		steam = {
			enable = true;
			package = pkgs.steam.override {
				extraProfile = ''
					export XCURSOR_THEME="Bibata-Modern-Ice"
					export XCURSOR_PATH="${pkgs.bibata-cursors}/share/icons''${XCURSOR_PATH:+:$XCURSOR_PATH}"
				'';
				extraEnv = {
					XCURSOR_SIZE = 64;
				};
				extraArgs = "-pipewire";
			};
			extraPackages = with pkgs; [
				gamescope gamescope-wsi
				inputs.scopebuddy.packages.${pkgs.stdenv.hostPlatform.system}.default
			];
			extraCompatPackages = with pkgs; [ proton-ge-bin ];
			extest.enable = true;
			remotePlay.openFirewall = true;
			localNetworkGameTransfers.openFirewall = false;
		};	
	};
}

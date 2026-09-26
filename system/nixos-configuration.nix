{ inputs, config, pkgs, ... }:

{
 	imports = [
 		"${inputs.disko}/module.nix"
 		./hardware-configuration.nix
 		./disko-configuration.nix
	];

#----- SYSTEM CONFIGURATION
	nixpkgs = {
		config.allowUnfree = true;
		#--- TEMPORARY: Workaround for https://github.com/NixOS/nixpkgs/pull/555938
		overlays = [
			(final: prev: {
				nautilus = prev.nautilus.overrideAttrs (old: {
					buildInputs = (old.buildInputs or [ ]) ++ [ final.glycin-loaders ];
				});
			})
		];
	};
	nix.settings.experimental-features = [ "nix-command" "flakes" ];

	#--- Boot, Network and Security
	boot = {
		loader = {
			systemd-boot.enable = true;
			efi.canTouchEfiVariables = true;
		};
		initrd = {
			verbose = false;
			kernelModules = [ "amdgpu" ];
		};
		plymouth = {
			enable = true;
		};
		consoleLogLevel = 3;
		kernelPackages = pkgs.linuxPackages_latest;
		kernelParams = [
			"quiet"
			"splash"
			"udev.log_level=3"
			"amdgpu.sg_display=0"
			"systemd.show_status=auto"
		];
		loader.timeout = 0;
	};

	networking = {
		hostName = "Carracosta";
		networkmanager.enable = true;
	};

	security = {
		rtkit.enable = true;
	};

	#--- Hardware
	hardware = {
		graphics = {
			enable = true;
			enable32Bit = true;
			extraPackages = with pkgs; [
				libglvnd
			];
		};
		enableRedistributableFirmware = true;
		cpu.amd.updateMicrocode = true;
		uinput.enable = true;
		steam-hardware.enable = true;
	};
	
	#--- Nix Services
	services = {
		printing.enable = true;
		gvfs.enable = true;
		gnome.gnome-keyring.enable = true;

		pipewire = {
			enable = true;
			alsa.enable = true;
			# Suggested by the NixOS wiki, but is this necessary on a 64-bit system?
			alsa.support32Bit = true;
			pulse.enable = true;
		};

		displayManager.gdm = {
			enable = true;
		};
		
		desktopManager.gnome = {
			enable = true;
		};

		gnome = {
			core-apps.enable = true;
			core-developer-tools.enable = false;
			games.enable = false;
		};
		
		flatpak = {
			enable = true;
			packages = [
				"com.discordapp.Discord"
				"io.github.alainm23.planify"
				"org.gnome.Maps"
				"org.gnome.Calculator"
				"net.nokyan.Resources"
				"io.github.nokse22.Exhibit"
				"io.github.diegopvlk.Cine"
				"org.gnome.Loupe"
				"org.gnome.Decibels"
				"org.gnome.SimpleScan"
				"org.gnome.Characters"
				"org.gnome.font-viewer"
				"org.gnome.baobab"
				"org.gnome.Calendar"
				"org.gnome.clocks"
				"org.gnome.Contacts"
				"org.gnome.Logs"
				"org.gnome.Weather"
				"com.github.neithern.g4music"
				"org.gnome.World.Secrets"
				"io.github.mpobaschnig.Vaults"
				"org.gnome.gitlab.YaLTeR.VideoTrimmer"
				"com.github.PintaProject.Pinta"
				"ca.desrt.dconf-editor"
				"io.github.fabrialberio.pinapp"
				"io.github.flattool.Ignition"
				"io.github.tanaybhomia.Whisp"
			];
		};
	};

	xdg.portal = {
		enable = true;
		extraPortals = with pkgs; [
			xdg-desktop-portal-gtk
		];
	};

#----- SYSTEM PACKAGES
	#--- Declare packages
	environment = {
		gnome.excludePackages = with pkgs; [
			snapshot
			gnome-music gnome-maps gnome-calculator gnome-connections gnome-characters decibels gnome-system-monitor gnome-font-viewer gnome-console gnome-calendar gnome-clocks gnome-contacts gnome-logs gnome-weather
			showtime loupe simple-scan papers seahorse epiphany
			gnome-tour yelp
		];
		
		systemPackages = with pkgs; [
			#- Core
			ghostty xwayland-satellite

			#- CLI
			fastfetch tldr starship git zip

			#- Themes
			morewaita-icon-theme
			
			#- GNOME Extensions
			gnomeExtensions.hot-edge
			gnomeExtensions.rounded-window-corners-reborn
			gnomeExtensions.vitals
			gnomeExtensions.weather-or-not
			gnomeExtensions.panel-corners
			gnomeExtensions.caffeine
		];
	};

	programs = {
		firefox = {
			enable = true;
			policies = {
				DisableFirefoxAccounts = true;
				PasswordManagerEnabled = false;
				AutofillAddressEnabled = false;
				AutofillCreditCardEnabled = false;
				HttpsOnlyMode = "enabled";
				SearchEngines = {
					Default = "DuckDuckGo";
					Remove = [ "Google" "Amazon.com" "Bing" "eBay" "Perplexity" ];
				};
				GenerativeAI = {
					Enabled = false;
				};
				SanitizeOnShutdown = {
					Cache = true;
					Cookies = true;
					FormData = true;
					Sessions = true;
					SiteSettings = true;
					Locked = false;
				};
				FirefoxHome = {
					Search = true;
					TopSites = true;
					SponsoredTopSites = false;
					Highlights = false;
					Pocket = false;
					Stories = false;
					SponsoredPocket = false;
					SponsoredStories = false;
					Snippets = false;
					Locked = true;
				};
				FirefoxSuggest = {
					Locked = true;
				};
				ExtensionSettings = let
					moz = short: "https://addons.mozilla.org/firefox/downloads/latest/${short}/latest.xpi";
				in {
					"*".installation_mode = "blocked";
					
					"uBlock0@raymondhill.net" = {
						install_url = moz "ublock-origin";
						installation_mode = "force_installed";
						updates_disabled = false;
					};
					"noai@duckduckgo.com" = {
						install_url = moz "duckduckgo-no-ai-search";
						installation_mode = "force_installed";
						updates_disabled = false;
					};
				};
			};
			preferences = {
				"browser.newtabpage.activity-stream.topSitesRows" = 4;
				"media.hardwaremediakeys.enabled" = false;
				"privacy.globalprivacycontrol.enabled" = true;
				"privacy.globalprivacycontrol.functionality.enabled" = true;
				"places.history.enabled" = false;
				"browser.urlbar.suggest.addons" = false;
				"browser.urlbar.suggest.bookmark" = false;
				"browser.urlbar.suggest.engines" = false;
				"browser.urlbar.suggest.history" = false;
				"browser.urlbar.suggest.recentsearches" = false;
				"browser.urlbar.suggest.topsites" = false;
				"browser.urlbar.suggest.openpage" = false;
				"browser.urlbar.suggest.quickactions" = false;
				"browser.urlbar.suggest.quicksuggest.all" = false;
				"browser.urlbar.suggest.quicksuggest.nonsponsored" = false;
				"browser.urlbar.suggest.quicksuggest.sponsored" = false;
				"browser.toolbars.bookmarks.visibility" = "never";
			};
		};
				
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

#----- USER CONFIGURATION
	time.timeZone = "America/New_York";
	i18n.defaultLocale = "en_US.UTF-8";

	i18n.extraLocaleSettings = {
		LC_ALL = "en_US.UTF-8";
	};

	users.users.Raindrop = {
		isNormalUser = true;
		description = "Raindrop - Desktop";
		extraGroups = [ "networkmanager" "wheel" ];
		packages = with pkgs; [
			bibata-cursors
		];
		shell = pkgs.zsh;
	};
	
	users.users.Gaming = {
		isNormalUser = true;
		description = "Raindrop - Game Mode";
		extraGroups = [ "networkmanager" "wheel" ];
		packages = with pkgs; [
			bibata-cursors
		];
		shell = pkgs.zsh;
	};

#----- VERSIONING
	system.stateVersion = "26.05"; # Don't touch this unless necessary
}

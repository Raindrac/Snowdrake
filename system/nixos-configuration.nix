{ inputs, pkgs, ... }:

{
 	imports = [
 		"${inputs.disko}/module.nix"
 		./hardware-configuration.nix
 		./disko-configuration.nix
 		./firefox-configuration.nix
 		./packages.nix
 		./users.nix
 		./bind-mounts.nix
	];

#----- SYSTEM CONFIGURATION
	nix.settings.experimental-features = [ "nix-command" "flakes" ];

	#--- Boot, Network and Security
	boot = {
		loader = {
			systemd-boot.enable = true;
			efi.canTouchEfiVariables = true;
		};
		initrd = {
			kernelModules = [ "amdgpu" ];
		};
		plymouth = {
			enable = true;
		};
		consoleLogLevel = 3;
		kernel.sysctl."kernel.yama.ptrace_scope" = 1; # Limit ptrace scope to parent/child for security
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
		nftables.enable = true;
		firewall = {
			enable = true;
			allowedTCPPorts = [
				3389 3390 # GNOME Remote Desktop Ports
				11434 # Local LLM Portal
			];
			allowedUDPPorts = [ 9 ]; # Wake On LAN Ports
		};
		interfaces = {
			enp10s0 = {
				wakeOnLan.enable = true;
			};
		};
	};
	
	security = {
		polkit.enable = true;
		#/ AI Start
		# TEMP: GDM 51.2 gates CreateRemoteDisplay on this action; GRD 51.0 doesn't ship the grant. (Same rule GRD 51.1 ships — can be removed once nixpkgs bumps GRD to 51.1.)
		polkit.extraConfig = ''
			polkit.addRule(function(action, subject) {
				if (action.id === "org.gnome.displaymanager.displayfactory.manage-user-displays" &&
						subject.user === "gnome-remote-desktop" &&
						subject.system_unit === "gnome-remote-desktop.service")
					return polkit.Result.YES;
				return polkit.Result.NOT_HANDLED;
			});
		'';
		#\ AI End
	};

	#--- Hardware
	hardware = {
		graphics = {
			enable = true;
			enable32Bit = true; # Necessary for Steam
			extraPackages = with pkgs; [
				libglvnd # Forgot what this is for lol
			];
		};
		enableRedistributableFirmware = true;
		cpu.amd.updateMicrocode = true;
		uinput.enable = true; # Necessary for Steam Input
		steam-hardware.enable = true;
	};
	
#----- SERVICES
	services = {
		udev = {
			#/ AI Start
			extraRules = ''
				# Keychron HIDRaw access
				SUBSYSTEM=="hidraw", SUBSYSTEMS=="usb", ATTRS{idVendor}=="3434", MODE="0660", TAG+="uaccess"
				# STMicroelectronics fallback
				SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", MODE="0660", TAG+="uaccess"
			'';
			#\ AI End
		};

		printing.enable = true;
		gvfs.enable = true;
		gnome = {
			gnome-keyring.enable = true;
			gnome-remote-desktop.enable = true;
		};

		pipewire = {
			enable = true;
			alsa.enable = true;
			alsa.support32Bit = true; # Suggested by the NixOS wiki, but is this necessary on a 64-bit system?
			pulse.enable = true;
		};

		displayManager.gdm = {
			enable = true;
		};
		
		desktopManager.gnome = {
			enable = true;
		};
	};
	
	virtualisation = {
		containers.enable = true;
		podman.enable = true;
		#/ AI Start
		# TEMP: crun 1.31 (in 26.11) fails `exec` under the user manager with EACCES on /proc/self/oom_score_adj (containers/crun#2466). Use 1.27.1.
		podman.package = pkgs.podman.override {
			crun = inputs.nixpkgs-temp.legacyPackages.x86_64-linux.crun;
		};
		#\ AI End
	};
	
	xdg.portal = {
		enable = true;
		extraPortals = with pkgs; [
			xdg-desktop-portal-gtk
		];
	};
	
	#--- GNOME Remote Desktop
	systemd.services = {
		gnome-remote-desktop = {
			wantedBy = [ "graphical.target" ];
		};
		
		#--- TEMPORARY: Workaround for https://github.com/NixOS/nixpkgs/issues/535360
		#/ AI Start
		gnome-remote-desktop-configuration = {
			serviceConfig.Environment = [
				"PATH=/run/wrappers/bin:/run/current-system/sw/bin:/run/current-system/profiles/per-user/root/bin"
				"SHELL=/run/current-system/sw/bin/bash"
			];
		};
		#\ AI End
	};
	
#----- TIME AND LOCALE
	time.timeZone = "America/New_York";
	i18n.defaultLocale = "en_US.UTF-8";

	i18n.extraLocaleSettings = {
		LC_ALL = "en_US.UTF-8";
	};

#----- VERSIONING
	system.stateVersion = "26.05"; # Don't touch this unless necessary
}

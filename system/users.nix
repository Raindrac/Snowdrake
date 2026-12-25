{ pkgs, ... }:

{
	users.groups.shared = { };
	
	users.users = {
		Raindrop = {
			isNormalUser = true;
			linger = true;
			description = "Raindrop - Desktop";
			extraGroups = [
				"networkmanager" "wheel"
				"shared" # Grants group access to shared home folders
				"uinput" # Used for permissionless Steam Controller input
				"systemd-journal" # sudo-less system journal access for automation
			];
			packages = with pkgs; [
				bibata-cursors
			];
			shell = pkgs.zsh;
		};

		Gaming = {
			isNormalUser = true;
			description = "Raindrop - Game Mode";
			extraGroups = [
				"networkmanager" "wheel" "shared" "uinput"
			];
			packages = with pkgs; [
				bibata-cursors
			];
			shell = pkgs.zsh;
		};
		
		syncthing.extraGroups = [ "shared" ];
	};
}


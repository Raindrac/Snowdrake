{ pkgs, ... }:

{
	users.groups.shared = { };
	
	users.users = {
		Raindrop = {
			isNormalUser = true;
			linger = true;
			description = "Raindrop - Desktop";
			extraGroups = [ "networkmanager" "wheel" "shared" ];
			packages = with pkgs; [
				bibata-cursors
			];
			shell = pkgs.zsh;
		};

		Gaming = {
			isNormalUser = true;
			description = "Raindrop - Game Mode";
			extraGroups = [ "networkmanager" "wheel" "shared" ];
			packages = with pkgs; [
				bibata-cursors
			];
			shell = pkgs.zsh;
		};
	};
}


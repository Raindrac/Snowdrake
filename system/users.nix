{ pkgs, ... }:

{
	users.users = {
		Raindrop = {
			isNormalUser = true;
			description = "Raindrop - Desktop";
			extraGroups = [ "networkmanager" "wheel" ];
			packages = with pkgs; [
				bibata-cursors
			];
			shell = pkgs.zsh;
		};

		Gaming = {
			isNormalUser = true;
			description = "Raindrop - Game Mode";
			extraGroups = [ "networkmanager" "wheel" ];
			packages = with pkgs; [
				bibata-cursors
			];
			shell = pkgs.zsh;
		};
	};
}


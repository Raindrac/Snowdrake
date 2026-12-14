{ lib, ... }:

{
	programs = {
		zsh = {
			enable = true;
			initContent = ''
				eval "$(starship init zsh)"
				
				autoload -Uz _correct_filename
				autoload -Uz _complete
				autoload -Uz _expand_alias
				
				bindkey $'\e[1;5D' backward-word   # Ctrl-Left
				bindkey $'\e[1;5C' forward-word    # Ctrl-Right
				bindkey $'\e[1;2D' vi-backward-blank-word   # Shift-Left
				bindkey $'\e[1;2C' vi-forward-blank-word    # Shift-Right
			'';
		};
		atuin = {
			enable = true;
			settings = {
				enter_accept = true;
				records = true;
			};
		};
	};
}

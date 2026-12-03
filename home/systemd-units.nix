{ pkgs, lib, ... }:

{
	systemd.user = {
		timers = {
			"garbage-collector" = {
				Unit = {
					Description = "daily timer for garbage collection";
				};
				Install = {
					WantedBy = [ "timers.target" ];
				};
				Timer = {
					AccuracySec = "1h";
					OnCalendar = "*-*-* 4:00:00";
					Persistent = true;
					Unit = "garbage-collector.service";
				};
			};
		};
		
		services = {
			"garbage-collector" = {
				Unit = {
					Description = "garbage collector";
				};
				Service = {
					Type = "oneshot";
					#/ AI Start
					ExecStart = pkgs.writeShellScript "garbage-collector.sh" ''
						set -eu
						
						delete_all=(
							"$HOME/Downloads"
							"$HOME/Desktop"
						)

						for dir in "''${delete_all[@]}"; do
							count=$(find "$dir" -depth \( \( -daystart -mtime +7 \) -o \( -type d -empty \) ! -path "$dir" \) -print -delete | wc -l)
							
							echo "Deleted $count items in ''${dir}"
						done
					'';
					#\ AI End
				};
			};
			
			"rescrobbled" = {
				Unit = {
					Description = "Rescrobbled daemon";
					After = [ "graphical-session.target" ];
					PartOf = [ "graphical-session.target" ];
				};
				Service = {
					#/ AI Start
					ExecStart = lib.getExe pkgs.rescrobbled;
					#\ AI End
				};
				Install.WantedBy = [ "graphical-session.target" ];
			};
		};
	};
}

{ ... }:

# I'm not allowing myself to let AI write code for this and idk how to do it right (which is dynamically)
# Fix this copy/pasted humanslop later
{
	fileSystems."/home/Raindrop/Music" = {
		device = "/home/Shared/Music";
		fsType = "none";
		options = [ "bind" ];
	};
	
	fileSystems."/home/Raindrop/Games" = {
		device = "/home/Shared/Games";
		fsType = "none";
		options = [ "bind" ];
	};
	
	fileSystems."/home/Raindrop/Documents" = {
		device = "/home/Shared/Documents";
		fsType = "none";
		options = [ "bind" ];
	};
	
	fileSystems."/home/Raindrop/Pictures" = {
		device = "/home/Shared/Pictures";
		fsType = "none";
		options = [ "bind" ];
	};
	
	fileSystems."/home/Raindrop/Videos" = {
		device = "/home/Shared/Videos";
		fsType = "none";
		options = [ "bind" ];
	};
	
	fileSystems."/home/Gaming/Music" = {
		device = "/home/Shared/Music";
		fsType = "none";
		options = [ "bind" ];
	};
	
	fileSystems."/home/Gaming/Games" = {
		device = "/home/Shared/Games";
		fsType = "none";
		options = [ "bind" ];
	};
	
	fileSystems."/home/Gaming/Documents" = {
		device = "/home/Shared/Documents";
		fsType = "none";
		options = [ "bind" ];
	};
	
	fileSystems."/home/Gaming/Pictures" = {
		device = "/home/Shared/Pictures";
		fsType = "none";
		options = [ "bind" ];
	};
	
	fileSystems."/home/Gaming/Videos" = {
		device = "/home/Shared/Videos";
		fsType = "none";
		options = [ "bind" ];
	};
}

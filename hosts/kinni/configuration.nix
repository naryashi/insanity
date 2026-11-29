{...}: {
  # Host entry point: hardware and system modules.
  imports = [
    ./hardware
    ./system
  ];
	nix.settings.experimental-features = [ "nix-command" "flakes" ];
	nixpkgs.config = {
           problems.handlers = {
             "gtk+".broken = "warn"; # or "ignore"
           };
	};

}

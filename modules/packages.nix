{pkgs, ...}:

{
	environment.systemPackages = with pkgs; [
		compose2nix # pour transformer des docker compose file en nix file
	];
}

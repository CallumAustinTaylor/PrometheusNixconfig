{ config, pkgs, ... }:

{
	security.doas.enable = true;
	security.sudo.enable = false;
	security.doas.extraRules = [{ 
		users = ["callum"];
		keepEnv = true;
		persist = true;
	}];
}

# Conf incus, voir : https://wiki.nixos.org/wiki/Incus
{pkgs, ...}:

{
	virtualisation.incus = {
		enable = true;
		ui.enable = true;
	};
	networking.nftables.enable = true;
	networking.firewall.trustedInterfaces = [ "incusbr0" ];
	networking.firewall.allowedTCPPorts = [ 8443 ];

	virtualisation.incus.preseed = {
	  networks = [
	    {
	      config = {
		"ipv4.address" = "10.0.100.1/24";
		"ipv4.nat" = "true";
	      };
	      name = "incusbr0";
	      type = "bridge";
	    }
	  ];
	  profiles = [
	    {
	      devices = {
		eth0 = {
		  name = "eth0";
		  network = "incusbr0";
		  type = "nic";
		};
		root = {
		  path = "/";
		  pool = "default";
		  size = "35GiB";
		  type = "disk";
		};
	      };
	      name = "default";
	    }
	  ];
	  storage_pools = [
	    {
	      config = {
		source = "/var/lib/incus/storage-pools/default";
	      };
	      driver = "dir";
	      name = "default";
	    }
	  ];
	};
}

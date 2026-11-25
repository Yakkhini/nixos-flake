{inputs, ...}: {
  flake.nixosConfigurations.yunyoo = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = inputs;
    modules = [
      inputs.disko.nixosModules.disko

      ({modulesPath, ...}: {
        imports = [
          (modulesPath + "/installer/scan/not-detected.nix")
          (modulesPath + "/profiles/qemu-guest.nix")
          ./_disk-config.nix
        ];
      })

      ({
        lib,
        pkgs,
        ...
      }: {
        networking = {
          hostName = "yunyoo";
          useDHCP = false;
        };

        networking.nftables.enable = true;
        networking.firewall.allowedTCPPorts = [443];

        boot.loader.grub = {
          # no need to set devices, disko will add all devices that have a EF02 partition to the list already
          # devices = [ ];
          enable = true;
          efiSupport = false;
        };

        boot.kernelPackages = pkgs.linuxPackages_xanmod;
        boot.kernelModules = ["sch_fq"];
        boot.kernel.sysctl = {
          "net.core.default_qdisc" = "fq";
          "net.ipv4.tcp_congestion_control" = "bbr";
        };

        boot.zswap = {
          enable = true;
          maxPoolPercent = 20;
        };

        swapDevices = [
          {
            device = "/var/lib/swapfile";
            size = 2 * 1024;
          }
        ];

        services.qemuGuest.enable = true;
        services.resolved.enable = true;
        services.cloud-init = {
          enable = true;
          network.enable = true;
          settings = {
            datasource_list = ["NoCloud"];
            preserve_hostname = true;
            allow_userdata = false;
            vendor_data.enabled = false;
            vendor_data2.enabled = false;
            cloud_init_modules = [];
          };
        };

        # Read the provider's CIDATA network configuration without running seed scripts.
        systemd.services = {
          cloud-init.enable = false;
          cloud-config.enable = false;
          cloud-final.enable = false;
        };

        services.openssh = {
          enable = true;
          ports = [22112];
          settings = {
            KbdInteractiveAuthentication = false;
            KexAlgorithms = ["mlkem768x25519-sha256"];
            PasswordAuthentication = false;
            PermitRootLogin = "prohibit-password";
          };
        };

        services.journald.settings.Journal = {
          SystemMaxUse = "200M";
        };

        nix.gc = {
          automatic = true;
          dates = "weekly";
          options = "--delete-older-than 14d";
        };
        nix.optimise = {
          automatic = true;
          dates = ["weekly"];
        };

        environment.systemPackages = map lib.lowPrio [
          pkgs.curl
          pkgs.fastfetch
          pkgs.gitMinimal
          pkgs.helix
        ];

        users.users.root.openssh.authorizedKeys.keys = [
        ];

        system.stateVersion = "26.11";
      })
    ];
  };
}

{...}: {
  flake.modules.homeManager.ssh = {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "*" = {
          IdentityFile = [
            "~/.ssh/id_mldsa44_ed25519"
            "~/.ssh/id_ed25519"
          ];
        };

        "github.com" = {
          HostName = "ssh.github.com";
          Port = 443;
          User = "git";
        };
      };
    };
  };
}

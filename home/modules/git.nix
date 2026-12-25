{ config, ... }:
{
  programs.git = {
    enable = true;

    ignores = [
      ".DS_Store"
      ".env"
      "*.local"
      "*.key"
    ];

    settings = {
      user = {
        name = "Yahddyyp";
        email = "yahddyyp+gh@gmail.com";
      };

      init.defaultBranch = "main";

      core = {
        editor = "nvim";
        pager = "tuicr --stdin";
      };

      interactive.diffFilter = "delta --color-only";

      delta = {
        navigate = true;
        line-numbers = true;
        features = "catppuccin-mocha";
      };

      push.autoSetupRemote = true;

      credential.helper = "osxkeychain";
    };

    includes = [
      {
        path = "${config.catppuccin.sources.delta}/catppuccin.gitconfig";
      }
    ];
  };
}

{ username, ... }:
{
  programs.nixcord = {
    enable = true;
    user = username;

    discord.phoenix = {
      enable = true;
      clientMod = "sunbird";
    };

    config.plugins.sunbird = {
      blur-nsfw.enable = true;
      call-timer.enable = true;
      dearrow.enable = true;
      fakenitro.enable = true;
      fix-embeds.enable = true;
      gif-paste.enable = true;
      gif-provider-switcher.enable = true;
      member-count.enable = true;
      no-ads.enable = true;
      no-f1.enable = true;
      no-telemetry.enable = true;
      reverse-image-search.enable = true;
      taptap.enable = true;
      silent-typing.enable = true;
      translate.enable = true;
      better-folders.enable = true;
      spoiler-mode.enable = true;

      show-me-your-name = {
        enable = true;
        memberList = false;
      };

      font-changer = {
        enable = true;
        main = "Maple Mono NF";
        mono = "Maple Mono NF";
      };

      desktop-themes = {
        enable = true;
        theme = "Catppuccin Mocha";
      };
    };
  };
}

{ pkgs, config, ... }:
{
  services.jankyborders = {
    enable = true;
    package = config.lib.appIdentity.mkAppBundle {
      package = pkgs.jankyborders;
      identifier = "com.felixkratz.borders";
    };

    active_color = "0xffcba6f7";
    inactive_color = "0x00000000";
    width = 4.0;
    ax_focus = true;
    hidpi = true;
    blacklist = [
      "Steam"
      "Steam Helper"
    ];
  };

  launchd.user.agents.jankyborders.serviceConfig = {
    ProcessType = "Interactive";
    StandardOutPath = "/tmp/borders.out.log";
    StandardErrorPath = "/tmp/borders.err.log";
  };
}

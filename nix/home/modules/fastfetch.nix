{ ... }:
let
  esc = builtins.fromJSON ''"\u001b"'';
in
{
  programs.fastfetch = {
    enable = true;

    settings = {
      display = {
        key = {
          width = 10;
        };
        size = {
          binaryPrefix = "jedec";
        };
        separator = "";
      };

      logo = {
        type = "kitty-direct";
        source = "${../../configs/fastfetch/emilia.png}";
        width = 28;
        height = 14;
        padding = {
          top = 0;
          left = 1;
        };
      };

      modules = [
        "break"
        {
          type = "host";
          key = "ho";
          keyColor = "#CBA6F7";
          format = "{name}";
        }
        {
          type = "os";
          key = "os";
          keyColor = "#94E2D5";
          format = "{name}";
        }
        {
          type = "kernel";
          key = "ker";
          keyColor = "#74C7EC";
        }
        {
          type = "packages";
          key = "pkgs";
          keyColor = "#F9E2AF";
          format = "{brew} (brew), {brew-cask} (brew-cask), {nix-system} (nix), {nix-user} (nix-user)";
        }
        {
          type = "shell";
          key = "sh";
          keyColor = "#F5C2E7";
          format = "{pretty-name}";
        }
        {
          type = "terminal";
          key = "ter";
          keyColor = "#94E2D5";
          format = "{pretty-name}";
        }
        {
          type = "terminalfont";
          key = "fn";
          keyColor = "#F5C2E7";
        }
        {
          type = "wm";
          key = "wm";
          keyColor = "#89DCEB";
        }
        {
          type = "uptime";
          key = "up";
          keyColor = "#FAB387";
        }
        {
          type = "cpu";
          key = "cpu";
          keyColor = "#CBA6F7";
          format = "{name}";
        }
        {
          type = "memory";
          key = "ram";
          keyColor = "#94E2D5";
          format = "{used} / {total}";
        }
        {
          type = "disk";
          key = "disk";
          keyColor = "#74C7EC";
          folders = [ "/" ];
          format = "{size-used} / {size-total}";
        }
        {
          type = "battery";
          key = "bat";
          keyColor = "#A6E3A1";
          format = "{capacity} {status}{?time-formatted} {time-hours}:{time-minutes:02} remaining{?}";
        }
        "break"
        {
          type = "custom";
          format = "${esc}[38;2;249;226;175m󰮯${esc}[0m ${esc}[38;2;203;166;247m󰊠${esc}[0m ${esc}[38;2;116;199;236m󰊠${esc}[0m ${esc}[38;2;245;194;231m󰊠${esc}[0m ${esc}[38;2;250;179;135m󰊠${esc}[0m ${esc}[38;2;166;227;161m󰊠${esc}[0m ${esc}[38;2;148;226;213m󰊠${esc}[0m ${esc}[38;2;180;190;254m󰊠${esc}[0m";
        }
      ];
    };
  };
}

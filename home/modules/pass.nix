{ pkgs, inputs, ... }:
let
  pass-tomb = inputs.pass-tomb-osx.packages.${pkgs.stdenv.hostPlatform.system}.default;
  pass-extensions = pkgs.fetchFromGitHub {
    owner = "Yahddyyp";
    repo = "pass-extensions";
    rev = "22c14c8d198852469300f81d09e888113067278a";
    hash = "sha256-iEjPaurRe9MqZmK7ZOpsrsdgu6Eu+q9z74vg5pjy4Cw=";
  };
in
{
  programs.password-store = {
    enable = true;

    package = pkgs.pass.withExtensions (exts: with exts; [
      pass-otp
      pass-audit
      pass-update
      pass-file
      pass-tomb
    ]);

    settings = {
      PASSWORD_STORE_EXTENSIONS_DIR = "$HOME/.local/share/pass-extensions";
      PASSWORD_STORE_ENABLE_EXTENSIONS = "true";
    };
  };

  home.file = {
    ".local/share/pass-extensions/tomb.bash" = {
      executable = true;
      text = ''
        #!/bin/bash
        exec ${pass-tomb}/bin/pass-tomb "$@"
      '';
    };

    ".local/share/pass-extensions/open.bash" = {
      executable = true;
      text = ''
        #!/bin/bash
        exec ${pass-tomb}/bin/pass-open "$@"
      '';
    };

    ".local/share/pass-extensions/close.bash" = {
      executable = true;
      text = ''
        #!/bin/bash
        exec ${pass-tomb}/bin/pass-close "$@"
      '';
    };

    ".local/share/pass-extensions/timer.bash" = {
      executable = true;
      text = ''
        #!/bin/bash
        exec ${pass-tomb}/bin/pass-timer "$@"
      '';
    };

    ".local/share/pass-extensions/rg.bash" = {
      source = "${pass-extensions}/extensions/rg.bash";
      executable = true;
    };

    ".local/share/pass-extensions/lazygit.bash" = {
      source = "${pass-extensions}/extensions/lazygit.bash";
      executable = true;
    };

    ".local/share/pass-extensions/alias.bash" = {
      source = "${pass-extensions}/extensions/alias.bash";
      executable = true;
    };
  };
}

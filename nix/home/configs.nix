{ config, username, ... }:
let
  repoConfigsDir = "/etc/nix-darwin/configs";
in {
  xdg.configFile."nvim"       = { source = config.lib.file.mkOutOfStoreSymlink "${repoConfigsDir}/nvim"; };
  xdg.configFile."sketchybar" = { source = ../configs/sketchybar; recursive = true; };
}

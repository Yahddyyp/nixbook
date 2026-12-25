{ ... }:
{
  programs.tuicr = {
    enable = true;

    settings = {
      theme = "catppuccin-mocha";
      diff_view = "unified";
      ignore_whitespace = false;
      mouse = true;
      leader = " ";
      review_watch_interval_ms = 1000;
    };
  };
}

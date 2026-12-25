final: prev: {
  yabai = prev.yabai.overrideAttrs (finalAttrs: _: {
    version = "7.14.0";

    src = prev.fetchFromGitHub {
      owner = "Christian-SC26";
      repo = "yabai";
      rev = "v${finalAttrs.version}";
      hash = "sha256-H0gu99V+ofIXcNIKmmiMqI9eR1NO/NxgP7H1Q+MF4Zs=";
    };
  });
}

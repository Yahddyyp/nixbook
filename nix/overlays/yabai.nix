final: prev: {
  yabai = prev.yabai.overrideAttrs (_: {
    version = "7.9.1";

    src = prev.fetchFromGitHub {
      owner = "Christian-SC26";
      repo = "yabai";
      rev = "v7.9.1";
      hash = "sha256-YFlA4Df/glx7oknVoDZ7nTDewgvh+zMRLCnn7jTAxbI=";
    };
  });
}

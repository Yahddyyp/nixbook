final: prev: {
  yabai = prev.yabai.overrideAttrs (_: {
    version = "7.11.1";

    src = prev.fetchFromGitHub {
      owner = "Christian-SC26";
      repo = "yabai";
      rev = "v7.11.1";
      hash = "sha256-lJXYSvRKCFLLqMBGS58sdEYyCatNJ3shP2NCCQcbN0w=";
    };
  });
}

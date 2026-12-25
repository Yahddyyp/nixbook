final: prev: {
  skhd = prev.stdenv.mkDerivation (finalAttrs: {
    pname = "skhd";
    version = "0.2.4";

    src = prev.fetchFromGitHub {
      owner = "jackielii";
      repo = "skhd.zig";
      rev = "v${finalAttrs.version}";
      hash = "sha256-wUhUggFHgfpdpRZsvRX4+CpfcltgIJSF89J9ymhAcaQ=";
    };

    nativeBuildInputs = [ prev.zig_0_17.hook prev.xcbuild ];
    dontSetZigDefaultFlags = true;

    zigBuildFlags = [
      "--release=fast"
      "-Dcpu=baseline"
      "--system"
      (prev.linkFarm "skhd-zig-deps" [{
        name = "zbench-0.15.0-YTdc77dOAQAb4XlsyLbAG1h5Jtcl4jtVhiTKL-16vTfo";
        path = prev.fetchFromGitHub {
          owner = "hendriknielaender";
          repo = "zbench";
          rev = "v0.15.0";
          hash = "sha256-GgFdQYcu3ogSWpZYN8QHIkDLV7BbluXL7dTER4zfbzw=";
        };
      }])
    ];

    meta.mainProgram = "skhd";
  });
}

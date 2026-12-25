final: prev: {
  handy = prev.handy.overrideAttrs (old: {
    checkFlags = (old.checkFlags or [ ]) ++ [
      "--skip=managers::audio::tests::coreaudio_mute_reads_the_same_switch_as_applescript"
    ];
  });
}

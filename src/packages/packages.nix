{ callPackage }:
{
  rime-prelude = callPackage ./rime-prelude.nix { };
  rime-luna-pinyin = callPackage ./rime-luna-pinyin.nix { };
  rime-essay = callPackage ./rime-essay.nix { };
  rime-emoji = callPackage ./rime-emoji.nix { };
  plum = callPackage ./plum.nix { };
}

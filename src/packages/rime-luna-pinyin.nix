{
  stdenvNoCC,
  fetchFromGitHub,
}:
stdenvNoCC.mkDerivation {
  pname = "rime-luna-pinyin";
  version = "0-unstable-2026-07-10";

  src = fetchFromGitHub {
    owner = "rime";
    repo = "rime-luna-pinyin";
    rev = "56b934b099dfbeab842320f13aa8b461a6ab3e42";
    hash = "sha256-yXkF2f980Z0OMb39QQHknqodzIj3SyW23NVo+1C2p/s=";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r . $out/
    runHook postInstall
  '';
}

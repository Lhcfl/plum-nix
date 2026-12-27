{
  stdenvNoCC,
  fetchFromGitHub,
}:
stdenvNoCC.mkDerivation {
  pname = "rime-emoji";
  version = "0-unstable-2026-03-25";

  src = fetchFromGitHub {
    owner = "rime";
    repo = "rime-emoji";
    rev = "d1dbb424124fc50452a179300c7f287dbcc0db64";
    hash = "sha256-QqHauKSfyi+heseUTQ+gztjkdoSGGfw/jRorFxSiXOo=";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r . $out/
    runHook postInstall
  '';
}

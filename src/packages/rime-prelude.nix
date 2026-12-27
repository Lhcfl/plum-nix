{
  stdenvNoCC,
  fetchFromGitHub,
}:
stdenvNoCC.mkDerivation {
  pname = "rime-prelude";
  version = "0-unstable-2026-05-09";

  src = fetchFromGitHub {
    owner = "rime";
    repo = "rime-prelude";
    rev = "082425ea0684bca36474415d4a0e8db9b016487e";
    hash = "sha256-roHPpaAbsnQgnz6kupMz/kHFQWwshRYojNsdS5iFApI=";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r . $out/
    runHook postInstall
  '';
}

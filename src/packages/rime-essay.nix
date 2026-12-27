{
  stdenvNoCC,
  fetchFromGitHub,
}:
stdenvNoCC.mkDerivation {
  pname = "rime-essay";
  version = "0-unstable-2026-09-23";

  src = fetchFromGitHub {
    owner = "rime";
    repo = "rime-essay";
    rev = "054920de4f54c9e5994276a96a4fc2a35cb51aa3";
    hash = "sha256-K98ezXSFQYxcEUZ2EzTZwdA+JljAgrsGax4Wth73F80=";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r . $out/
    runHook postInstall
  '';
}

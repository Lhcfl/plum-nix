{
  stdenvNoCC,
  fetchFromGitHub,
}:
stdenvNoCC.mkDerivation {
  pname = "plum";
  version = "0-unstable-2026-05-08";

  src = fetchFromGitHub {
    owner = "rime";
    repo = "plum";
    rev = "b1be1969f914cc005add4090631b855db00c2591";
    hash = "sha256-o16OYMjYrLhoo0H9hw7s/VnXAs+vS0OIY29T1v96WDE=";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r . $out/
    runHook postInstall
  '';
}

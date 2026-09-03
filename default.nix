{pkgs, ...}  :
pkgs.buildNpmPackage  {
  pname = "humble";
  version = "1.0.0";

  src = ./.;

  npmDepsHash = "sha256-fddgLwuklD3V5QDP7NnvP8jnsiZgvBimMFjCF4us2CM=";

  npmBuildScript = "build";

  installPhase = ''
    runHook preInstall

    mkdir -p $out
    cp -r dist/* $out/

    runHook postInstall
  '';
}

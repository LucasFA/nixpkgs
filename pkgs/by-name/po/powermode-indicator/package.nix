{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  pkg-config,
  glib,
  gtkmm3,
  glibmm_2_4,
  libappindicator,
  nix-update-script,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "powermode-indicator";
  version = "0.2.0";

  src = fetchFromGitHub {
    owner = "PiyushXCoder";
    repo = "powermode-indicator";
    tag = "v${finalAttrs.version}";
    hash = "sha256-/cCLrTWWHrJMq2sZoOPuR5SlXDIaT82Inse7rGK4R+A=";
  };

  nativeBuildInputs = [
    cmake
    glib # for glib-compile-resources
    pkg-config
  ];
  buildInputs = [
    libappindicator
    gtkmm3
    glibmm_2_4
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    homepage = "https://github.com/PiyushXCoder/powermode-indicator";
    description = "Tray tool for power profiles management";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    maintainers = [ lib.maintainers.aacebedo ];
    mainProgram = "powermode-indicator";
  };
})

{
  lib,
  stdenv,
  fetchFromGitHub,
  wrapGAppsHook3,
  desktop-file-utils,
  glib,
  gtk3,
  json-glib,
  libgee,
  meson,
  ninja,
  pkg-config,
  python3,
  vala,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "remontoire";
  version = "1.4.4-unstable-2026-10-24";

  src = fetchFromGitHub {
    owner = "regolith-linux";
    repo = "remontoire";
    rev = "43ae43349f8f305b826d1a1bb7eef9fd1581865a";
    hash = "sha256-O+sfBEFOaCSVCe7r30jU+ZPuljkliWH1Ke1GH6d/Eb8=";
  };

  nativeBuildInputs = [
    glib
    meson
    ninja
    pkg-config
    python3
    vala
    wrapGAppsHook3
    desktop-file-utils
  ];

  buildInputs = [
    gtk3
    json-glib
    libgee
  ];

  postPatch = ''
    chmod +x build-aux/meson/postinstall.py
    patchShebangs build-aux/meson/postinstall.py
  '';

  doCheck = true;

  meta = {
    description = "Small GTK app for presenting keybinding hints";
    mainProgram = "remontoire";
    homepage = "https://github.com/regolith-linux/remontoire";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ aacebedo ];
  };
})

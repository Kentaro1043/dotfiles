{
  cmake,
  fetchFromGitHub,
  fcitx5,
  kdePackages,
  lib,
  libxkbcommon,
  openssl,
  pkg-config,
  rustPlatform,
}:
rustPlatform.buildRustPackage {
  pname = "fcitx5-karukan";
  version = "0.1.0-unstable-2026-11-21";

  src = fetchFromGitHub {
    owner = "togatoga";
    repo = "karukan";
    rev = "2f0a00a1802538b668e11b49760d4a97f717b637";
    hash = "sha256-Qkubj92MZM7EfoWJKg0mCCrPDxNWkjz/YYsEa7Fs6JY=";
  };
  cargoHash = "sha256-ZsO9FZ2GotgsoB9Nb9mSqZzGCIkfc3tX5XUWv5rqzFg=";

  nativeBuildInputs = [cmake kdePackages.extra-cmake-modules pkg-config rustPlatform.bindgenHook];
  buildInputs = [fcitx5 kdePackages.extra-cmake-modules libxkbcommon openssl];

  cmakeFlags = ["-DKARUKAN_NATIVE=OFF"];
  KARUKAN_VERSION = "0.1.0+g2f0a00a";

  configurePhase = ''
    pushd karukan-im/fcitx5/fcitx5-addon
    cmakeConfigurePhase
    popd
  '';
  buildPhase = ''
    runHook preBuild
    cmake --build karukan-im/fcitx5/fcitx5-addon/build
    runHook postBuild
  '';
  installPhase = ''
    runHook preInstall
    cmake --install karukan-im/fcitx5/fcitx5-addon/build
    runHook postInstall
  '';
  doCheck = false;

  meta = {
    description = "Japanese input method for Fcitx5 with neural conversion";
    homepage = "https://github.com/togatoga/karukan";
    license = with lib.licenses; [mit asl20];
    platforms = lib.platforms.linux;
  };
}

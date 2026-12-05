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
  version = "0.1.0-unstable-2026-06-11";

  src = fetchFromGitHub {
    owner = "togatoga";
    repo = "karukan";
    rev = "3a96300e1005a80f6acb98b3dba877ed2041f8ba";
    hash = "sha256-KMC7YYFi0UbOkZM7Q/s1eYUXeV9R5JdQj9wtJj5bWBI=";
  };
  cargoHash = "sha256-4j43EwFsNdJ1HqMwdEE8IKC0y/2gKh0+zNUP5ViIy9k=";

  nativeBuildInputs = [cmake kdePackages.extra-cmake-modules pkg-config rustPlatform.bindgenHook];
  buildInputs = [fcitx5 kdePackages.extra-cmake-modules libxkbcommon openssl];

  configurePhase = ''
    pushd karukan-im/fcitx5-addon
    cmakeConfigurePhase
    popd
  '';
  buildPhase = ''
    runHook preBuild
    cmake --build karukan-im/fcitx5-addon/build
    runHook postBuild
  '';
  installPhase = ''
    runHook preInstall
    cmake --install karukan-im/fcitx5-addon/build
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

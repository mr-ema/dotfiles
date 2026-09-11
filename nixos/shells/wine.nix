{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    # Support both 32- and 64-bit applications
    wineWow64Packages.stable

    # Support 32-bit only
    wine

    # Support 64-bit only
    (wine.override { wineBuild = "wine64"; })

    # Support 64-bit only
    wine64

    # Wine-staging (version with experimental features)
    wineWow64Packages.staging

    # Winetricks (all versions)
    winetricks

    # Native Wayland support (unstable)
    wineWow64Packages.waylandFull
  ];
}

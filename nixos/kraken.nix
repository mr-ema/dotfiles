# My custom nixos configuration you can import it in "etc/nixos/configuration.nix"

{ config, pkgs, lib, ... }:

let
  unstable = import
    (fetchTarball {
      url = "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";
    })
    {
      inherit (pkgs.stdenv.hostPlatform) system;
    };
in
{
  # AI
  services.ollama = { enable = true; package = unstable.ollama; };

  # Packages
  environment.systemPackages =
    with pkgs; builtins.concatLists [
      [ coreutils openssh glibc xclip wget git curl ]

      [ figlet ripgrep jq ]
      [ dust btop hyperfine ]
      [ bat tldr entr ]
      [ ffmpeg imagemagick flameshot ]
      [ libreoffice ]

      [ zsh bash ]
      [ unstable.opencode unstable.ollama ]
      [ unstable.kitty unstable.neovim ]
      [ unstable.oh-my-posh unstable.fzf ]
    ];
  imports =
    [
      # Modules 
      ./modules/fhs-env.nix
      ./modules/hyprland.nix
    ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Enable extra-container
  programs.extra-container.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # Enable the Docker daemon
  virtualisation.docker.enable = true;

  # Environment variables
  environment.variables.EDITOR = "neovim";

  # Shell stuff
  users.defaultUserShell = pkgs.zsh;
  programs.zsh.enable = true;

  # Nix store optimization
  nix.settings.auto-optimise-store = true;

  # Garbage collect old builds
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than +3";
  };

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  system.copySystemConfiguration = true;
}

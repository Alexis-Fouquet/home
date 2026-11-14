{ pkgs, lib, game-mode, ... }:
{
  home.packages = with pkgs; [
    # TODO: why I have this?
    nerd-fonts.jetbrains-mono
    nix-tree
    godot-mono
    # TODO: find integrations and CLI apps
    # anki
  ] ++ lib.optionals game-mode [
    heroic
  ];

  programs = {
    btop.enable = true;
    lazygit.enable = true;
  };
}

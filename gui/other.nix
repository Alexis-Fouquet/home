{
  pkgs,
  zen-browser,
  ...
}:
{
  imports = [
    zen-browser.homeModules.beta
  ];

  home.packages = [
    # Just to have Zotero 8
    # unstable.zotero
    # In configuration.nix or home.nix
    pkgs.obsidian
  ];

  programs.zen-browser.enable = true;
}

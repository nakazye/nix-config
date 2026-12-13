{pkgs, ...}: {
  imports = [./common.nix];

  system.primaryUser = "nakazye";

  # Dockに固定表示するアプリケーション
  system.defaults.dock.persistent-apps = [
    "/System/Applications/Apps.app"
  ];

  # privateMacのみで使うGUIアプリ（共通分はcommon.nix）
  homebrew.casks = [
    "discord"
    "evernote"
  ];
}

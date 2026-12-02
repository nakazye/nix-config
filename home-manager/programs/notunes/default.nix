{
  config,
  pkgs,
  ...
}: {
  home.packages = [
    pkgs.brewCasks.notunes
  ];

  # ログイン時に自動起動
  # ストアの中の .app を直接起動すると、macOS がそのバンドルに保護の印（com.apple.macl）を付け、
  # nix-daemon がアプリ管理の許可なしには消せなくなる（nix-collect-garbage が止まる）。
  # そのため copyApps でコピーした先の .app を起動する
  launchd.agents.notunes = {
    enable = true;
    config = {
      ProgramArguments = ["${config.home.homeDirectory}/${config.targets.darwin.copyApps.directory}/noTunes.app/Contents/MacOS/noTunes"];
      RunAtLoad = true;
      KeepAlive = false;
    };
  };
}

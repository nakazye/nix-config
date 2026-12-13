# アプリ本体はHomebrew cask（nix-darwin/common.nix）で管理
{...}: {
  # ログイン時に自動起動
  launchd.agents.notunes = {
    enable = true;
    config = {
      ProgramArguments = ["/Applications/noTunes.app/Contents/MacOS/noTunes"];
      RunAtLoad = true;
      KeepAlive = false;
    };
  };
}

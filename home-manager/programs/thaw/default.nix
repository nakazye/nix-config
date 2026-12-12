# メニューバーの整理（更新の止まった Ice を引き継いだ版）
{pkgs, ...}: {
  home.packages = [pkgs.brewCasks.thaw];
}

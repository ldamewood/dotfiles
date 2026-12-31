{ pkgs, ... }:
{
  home.packages = [ pkgs.claude-code ];

  # Claude Code rewrites settings.json itself (e.g. via /config), replacing the
  # symlink with a regular file. force = true lets activation overwrite it instead
  # of aborting on the collision; keep settings you care about here.
  home.file.".claude/settings.json" = {
    force = true;
    text = builtins.toJSON {
      autoCompactEnabled = true;
      enabledPlugins = {
      };
    };
  };

  programs.zsh.shellAliases.cc = "claude";
}

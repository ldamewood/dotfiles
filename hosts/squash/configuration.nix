# squash is a headless remote Mac: no GUI apps, no Homebrew, no Dock/Finder
# settings. It exists to run claude/git/zsh over SSH and to act as an
# aarch64-linux builder. Shared settings come from ../common.nix and
# ../linux-builder.nix (see flake.nix).
{ ... }:
{
  hostSettings.username = "squash";

  # No 1Password desktop app here, so no agent socket to hand the
  # linux-builder ssh stanza — leave hostSettings.linuxBuilderIdentityAgent
  # at its default (null) and rely on the default SSH agent / identity files.

  # squash is a Macmini9,1 (M1 Mac mini, 8 cores / 8GB RAM) that also runs
  # Jellyfin — the default linux-builder VM sizing (32GB RAM, 6 cores) was
  # tuned for mbp and would far exceed this machine's physical memory.
  # Scale it down to leave headroom for the host OS and Jellyfin.
  hostSettings.linuxBuilderCores = 2;
  hostSettings.linuxBuilderMemorySize = 3 * 1024;
}

{ pkgs, ... }:
let
  suspendMode = pkgs.writeShellScriptBin "suspend-mode" (
    builtins.readFile ../scripts/suspend-mode/suspend-mode.sh
  );
in
{
  environment = {
    systemPackages = with pkgs; [
      suspendMode # Noctalia sleep

      # Viber
      (viber.overrideAttrs (oldAttrs: {
        postInstall = (oldAttrs.postInstall or "") + ''
          sed -i -E \
            's|^Exec=(.*)$|Exec=env FONTCONFIG_FILE=${../assets/viber-font.conf} \1|' \
            $out/share/applications/viber.desktop
        '';
      }))
    ];
  };

  # Workaround for Chrome's 10-bit video black-screen bug on NVIDIA + native Wayland
  nixpkgs.overlays = [
    (final: prev: {
      google-chrome = prev.google-chrome.override {
        commandLineArgs = "--disable-gpu-memory-buffer-video-frames";
      };
    })
  ];

  # Remove GTK titlebar buttons (system default; ~/.config/dconf/user can override)
  programs.dconf = {
    enable = true;
    profiles.user.databases = [
      {
        settings = {
          "org/gnome/desktop/wm/preferences" = {
            button-layout = ":";
          };
        };
      }
    ];
  };

  # Noctalia sleep
  security.sudo.extraRules = [
    {
      users = [ "rcsaquino" ];
      commands = [
        {
          command = "/run/current-system/sw/bin/suspend-mode";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];
}

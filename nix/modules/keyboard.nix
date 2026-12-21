{ ... }:

{
  # Remap physical keys before KDE and Hyprland apply the US/RU layouts.
  services.keyd = {
    enable = true;
    keyboards.default.settings = {
      global.overload_tap_timeout = 250;

      main = {
        leftalt = "layer(command)";
        rightalt = "layer(command)";
        leftmeta = "layer(option)";
        rightmeta = "layer(option)";
        capslock = "overload(meta, capslock)";
      };

      # Command uses Ctrl shortcuts by default. Keep physical Ctrl+C as SIGINT.
      "command:C" = {
        c = "C-insert";
        v = "S-insert";
        tab = "swapm(alt, A-tab)";
        # Tap Shift once while Alt is held so Hyprland sees Shift released first.
        space = "macro2(0, 0, macro(A-leftshift))";
        left = "home";
        right = "end";
        up = "C-home";
        down = "C-end";
      };

      # Option uses Alt shortcuts and moves or deletes one word at a time.
      "option:A" = {
        left = "C-left";
        right = "C-right";
        backspace = "C-backspace";
        delete = "C-delete";
      };
    };
  };
}

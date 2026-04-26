{ config, pkgs, ... }:

{
  options.programs.tinted-browse = {
    enable = pkgs.lib.mkEnableOption "Enable Tinted Browse";
    theme = pkgs.lib.mkOption {
      type = pkgs.lib.types.str;
      default = "base16/dracula";
      description = "The theme to use for Tinted Browse.";
    };
  };

  config = pkgs.lib.mkIf config.programs.tinted-browse.enable {
    home.file.".config/tinted-browse/config.json" = {
      text = pkgs.lib.generators.toJSON {} {
        theme = config.programs.tinted-browse.theme;
      };
    };
  };
}

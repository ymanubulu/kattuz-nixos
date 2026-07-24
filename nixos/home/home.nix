{ inputs, config, pkgs, ... }: {
  home.username = "ymanubulu";
  home.homeDirectory = "/home/ymanubulu";
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    (onlyoffice-desktopeditors.overrideAttrs (oldAttrs: {
      postFixup = (oldAttrs.postFixup or "") + ''
        wrapProgram $out/bin/onlyoffice-desktopeditors \
	  --set QT_QPA_PLATFORM xcb \
	  --add-flags "--disable-gpu"
      '';
    }))

    zsh-autosuggestions
    zsh-syntax-highlighting
    zsh-autocomplete
  ];

  imports = [
    inputs.noctalia.homeModules.default
    inputs.spicetify-nix.homeManagerModules.default
    ./starship.nix
  ];

  programs.noctalia = {
    enable = true;
    settings = {
      theme = {
        mode = "dark";
	source = "builtin";
	builtin = "Catppuccin";
      };
      wallpaper = {
        enable = true;
	default.path = "/home/ymanubulu/Pictures/Wallpapers/archtecture.jpg";
      };
    };
  };

  programs.spicetify = let
    spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system}; 
  in {
    enable = true;
    theme = spicePkgs.themes.comfy;
    colorScheme = "catppuccin-mocha";

    enabledExtensions = with spicePkgs.extensions; [
      adblock 
    ];
  }; 

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    oh-my-zsh = {
      enable = true;
      plugins = [ "git" ];
      theme = "";
    };

    initContent = ''
      source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
      source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
      source ${pkgs.zsh-autocomplete}/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh
      eval "$(starship init zsh)"
    '';

  };

  programs.mpv = {
    enable = true;
    scripts = with pkgs; [
      mpvScripts.uosc
      mpvScripts.thumbfast 
    ];
    scriptOpts = {
      uosc = {
        color = "foreground=cdd6f4,foreground_text=1e1e2e,background=1e1e2e,background_text=cdd6f4,curtain=181825,success=a6e3a1,error=f38ba8";
        # border_radius = 4;
        # opacity = "timeline=0.9,position=1,chapters=0.8,slider=0.9";
      };
    };
    config = {
      osc = "no";
      border = "no"; 
      background = "#1E1E2E";
      osd-back-color = "#11111B";
      osd-border-color = "#11111B";
      osd-color = "#CDD6F4";
      osd-shadow-color = "#1E1E2E";
      sub-color = "#CDD6F4";
      sub-border-color = "#11111B";
      sub-shadow-color = "#1E1E2E";
    };
  };

  gtk = {
    enable = true;
    font = {
      name = "SF Pro Display"; 
      size = 11;
      package = inputs.apple-fonts.packages.${pkgs.stdenv.hostPlatform.system}.sf-pro;
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
  };

  dconf.settings = {
    "org/gnome/desktop/wm/preferences" = {
      button-layout = ":close";
    };
  };

}

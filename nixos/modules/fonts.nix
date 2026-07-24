{ pkgs, inputs, ... }: {

  fonts = {
      enableDefaultPackages = true;
    
      packages = with pkgs; [
        nerd-fonts.jetbrains-mono  
        corefonts
	inputs.apple-fonts.packages.${pkgs.stdenv.hostPlatform.system}.sf-pro
        inputs.apple-fonts.packages.${pkgs.stdenv.hostPlatform.system}.sf-mono
        inputs.apple-fonts.packages.${pkgs.stdenv.hostPlatform.system}.sf-compact
      ];
  };

}

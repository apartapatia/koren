{pkgs}: let
  tex = pkgs.texliveSmall.withPackages (ps:
    with ps; [
      latexmk
      chktex
      latexindent
      collection-luatex
      collection-langcyrillic
      biblatex
      biblatex-gost
      biber
      algorithms
      algorithmicx
      chngcntr
      csquotes
      enumitem
      floatrow
      titlesec
      totcount
      ulem
    ]);
in
  pkgs.mkShellNoCC {
    packages = [tex pkgs.gnumake pkgs.poppler-utils pkgs.rclone pkgs.jq];
    FONTCONFIG_FILE = pkgs.makeFontsConf {
      fontDirectories = [pkgs.corefonts pkgs.liberation_ttf pkgs.dejavu_fonts];
      impureFontDirectories = [];
    };
  }

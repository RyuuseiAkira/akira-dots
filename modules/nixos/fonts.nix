{ pkgs, ... }:

let
  # Fetched directly: pkgs.google-fonts downloads the whole Google Fonts repo for one family.
  font =
    weight: hash:
    pkgs.fetchurl {
      url = "https://raw.githubusercontent.com/google/fonts/beb9d301cb48781efa4443109be639bd0615ab8c/ofl/bevietnampro/BeVietnamPro-${weight}.ttf";
      inherit hash;
    };
  beVietnamPro = pkgs.runCommand "be-vietnam-pro" { } ''
    install -Dm444 -t $out/share/fonts/truetype \
      ${font "Regular" "sha256-zR726dfbKK1c24imXMvmk4cOYNNAt5HzSdJINCtP5MM="} \
      ${font "Bold" "sha256-f3OP5cQ8iHKAeyDi0w1CFjYY3opNr39IqTmtrDLBaEc="}
  '';
in
{
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    noto-fonts-cjk-sans
    beVietnamPro
  ];
}

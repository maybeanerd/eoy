{ pkgs, ... }:

{
  packages = [
    pkgs.oxipng
    pkgs.jpegoptim
  ];

  scripts.optimize-images.exec = ''
    total() {
      find public -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' \) -exec wc -c {} + |
        awk '$NF != "total" { s += $1 } END { print s + 0 }'
    }
    before=$(total)
    find public -type f -iname '*.png' -exec oxipng -o 4 --strip safe {} +
    find public -type f \( -iname '*.jpg' -o -iname '*.jpeg' \) -exec jpegoptim --strip-com --strip-exif --strip-iptc --strip-xmp --all-progressive {} +
    after=$(total)
    awk -v b="$before" -v a="$after" 'BEGIN { printf "Saved %.2f MiB (%.1f%%): %.2f -> %.2f MiB\n", (b-a)/1048576, (b>0 ? (b-a)*100/b : 0), b/1048576, a/1048576 }'
  '';

  languages.javascript = {
    enable = true;
    package = pkgs.nodejs_26; # matches .nvmrc
    pnpm = {
      enable = true;
      package = pkgs.pnpm_12; # matches packageManager in package.json
      install.enable = true; # runs `pnpm i` on shell enter
    };
  };
}

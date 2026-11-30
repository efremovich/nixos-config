{
  lib,
  fetchurl,
  appimageTools,
  makeDesktopItem,
}:
let
  pname = "orca-slicer";
  version = "2.5.3";

  src = fetchurl {
    url = "https://github.com/OrcaSlicer/OrcaSlicer/releases/download/v2.5.3/OrcaSlicer_Linux_AppImage_Ubuntu2404_V2.5.3.AppImage";
    hash = "sha256-nyZ76w1iZNAybIiGFtKlqBRhrLhH3hxEpaMXizBJuJo=";
  };

  appimageContents = appimageTools.extractType2 {
    inherit pname version src;
  };

  desktopItem = makeDesktopItem {
    name = pname;
    exec = pname;
    icon = pname;
    desktopName = "OrcaSlicer";
    genericName = "G-code generator for 3D printers";
    categories = [
      "Graphics"
      "3DGraphics"
    ];
  };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraPkgs = pkgs: with pkgs; [ webkitgtk_4_1 libsoup_3 ];

  extraInstallCommands = ''
    mkdir -p $out/share
    cp -r ${desktopItem}/share/. $out/share/

    iconFile=$(find ${appimageContents} -type f \
      \( -iname 'orcaslicer*.png' -o -iname 'orca-slicer*.png' \) -print -quit)
    if [ -n "$iconFile" ]; then
      install -m 444 -D "$iconFile" "$out/share/icons/hicolor/256x256/apps/orca-slicer.png"
    fi
  '';

  meta = {
    description = "G-code generator for 3D printers (AppImage build)";
    homepage = "https://github.com/OrcaSlicer/OrcaSlicer";
    changelog = "https://github.com/OrcaSlicer/OrcaSlicer/releases/tag/v${version}";
    license = lib.licenses.agpl3Only;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}

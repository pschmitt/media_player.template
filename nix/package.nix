{
  lib,
  buildHomeAssistantComponent,
}:
let
  manifest = lib.importJSON ../custom_components/media_player_template/manifest.json;
in
buildHomeAssistantComponent {
  owner = "pschmitt";
  domain = "media_player_template";
  inherit (manifest) version;

  src = lib.fileset.toSource {
    root = ../.;
    fileset = ../custom_components;
  };

  meta = {
    description = "Home Assistant custom component: Media Player Template";
    homepage = "https://github.com/pschmitt/media_player.template";
    changelog = "https://github.com/pschmitt/media_player.template/releases";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
  };
}

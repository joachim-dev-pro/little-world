import 'ground_overlay.dart';
import 'ground_transition_config.dart';
import 'ground_transition_shape.dart';
import 'ground_transition_sprite_catalog.dart';
import 'ground_transition_catalogs.dart';
import 'ground_transition_detector.dart';

import '../sprite_sheet.dart';
import '../tile_neighborhood.dart';

import '../../world/tile.dart';
import '../../world/game_map.dart';


class GroundTransitionSelector {
  final GameMap gameMap;

  late final TileNeighborhood neighborhood =
      TileNeighborhood(gameMap);

  late final GroundTransitionDetector detector =
      GroundTransitionDetector(neighborhood);

  final Map<GroundTransitionCatalogType, GroundTransitionSpriteCatalog?>
      catalogs;


  GroundTransitionSelector(
    this.gameMap,
    SpriteSheet? grassSheet,
    SpriteSheet? dirtSheet,
    SpriteSheet? waterSheet,
  ) : catalogs = GroundTransitionCatalogs.create(
        grassSheet: grassSheet,
        dirtSheet: dirtSheet,
        waterSheet: waterSheet,
      );


  GroundOverlay? getOverlay(
    TileType type,
    int x, int y,
  ) {
    for (final config in GroundTransitionConfigs.all) {
      if (config.source != type) continue;

      final shape = switch (config.detection) {
        GroundTransitionDetection.border =>
            detector.detectBorder(x, y, config.target),
        GroundTransitionDetection.corner =>
            detector.detectCorner(x, y, config.target),
      };

      if (shape == GroundTransitionShape.none) continue;

      final catalog = catalogs[config.catalogType];
      if (catalog == null) continue;

      //final sprite = catalog.getSprite(shape);

      final sprite = catalog.getSprite(
        config.target == TileType.water &&
        config.detection == GroundTransitionDetection.corner
          ? switch (shape) {
              GroundTransitionShape.topLeft => GroundTransitionShape.bottomRight,
              GroundTransitionShape.topRight => GroundTransitionShape.bottomLeft,
              GroundTransitionShape.bottomLeft => GroundTransitionShape.topRight,
              GroundTransitionShape.bottomRight => GroundTransitionShape.topLeft,
              _ => shape,
            }
          : shape,
      );


      if (sprite == null) continue;

      final baseType =
        config.target== TileType.water &&
        config.detection == GroundTransitionDetection.corner
          ? TileType.water
          : switch (config.detection) {
        GroundTransitionDetection.border => config.target,
        GroundTransitionDetection.corner => config.source,
      };

      return GroundOverlay(
        source: config.source,
        target: config.target,
        baseType: baseType,
        sheet: catalog.sheet,
        sprite: sprite,
      );
    }

    return null;
  }

}
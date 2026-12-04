import 'package:little_world/game/world/sprites/ground/dirt_sprites.dart';
import 'package:little_world/game/world/sprites/ground/water_sprites.dart';

import 'ground_transition_sprite_catalog.dart';
import 'ground_transition_shape.dart';
import 'ground_transition_config.dart';

import 'sprite_sheet.dart';

import '../world/sprites/ground/grass_sprites.dart';


class GroundTransitionCatalogs {

  static Map<
    GroundTransitionCatalogType,
    GroundTransitionSpriteCatalog?
  > create({
      required SpriteSheet? grassSheet,
      required SpriteSheet? dirtSheet,
      required SpriteSheet? waterSheet,
  }) {
    return {
      GroundTransitionCatalogType.grassBorder:
          grassBorder(grassSheet),
      GroundTransitionCatalogType.grassCorners:
          grassCorners(grassSheet),

      GroundTransitionCatalogType.dirtBorder:
          dirtBorder(dirtSheet),
      GroundTransitionCatalogType.dirtCorners:
          dirtCorners(dirtSheet),

      GroundTransitionCatalogType.waterBorder:
          waterBorder(waterSheet),
      GroundTransitionCatalogType.waterCorners:
          waterCorners(waterSheet),
    };
  }


  // === GRASS ===================

  static GroundTransitionSpriteCatalog? grassBorder(
    SpriteSheet? sheet,
  ) {
    if (sheet == null) return null;

    return GroundTransitionSpriteCatalog(
      sheet: sheet,
      sprites: {
        GroundTransitionShape.top: GrassSprites.borderBottom,
        GroundTransitionShape.bottom: GrassSprites.borderTop,
        GroundTransitionShape.left: GrassSprites.borderRight,
        GroundTransitionShape.right: GrassSprites.borderLeft,

        GroundTransitionShape.topLeft: GrassSprites.borderBottomLeft,
        GroundTransitionShape.topRight: GrassSprites.borderBottomRight,
        GroundTransitionShape.bottomLeft: GrassSprites.borderTopLeft,
        GroundTransitionShape.bottomRight: GrassSprites.borderTopRight,
      },
    );
  }

  static GroundTransitionSpriteCatalog? grassCorners(
    SpriteSheet? sheet,
  ) {
    if (sheet == null) return null;

    return GroundTransitionSpriteCatalog(
      sheet: sheet,
      sprites: {
        GroundTransitionShape.topLeft: GrassSprites.cornerTopLeft,
        GroundTransitionShape.topRight: GrassSprites.cornerTopRight,
        GroundTransitionShape.bottomLeft: GrassSprites.cornerBottomLeft,
        GroundTransitionShape.bottomRight: GrassSprites.cornerBottomRight,
      },
    );
  }

  
  // === DIRT ===================

  static GroundTransitionSpriteCatalog? dirtBorder(
    SpriteSheet? sheet,
  ) {
    if (sheet == null) return null;

    return GroundTransitionSpriteCatalog(
      sheet: sheet,
      sprites: {
        GroundTransitionShape.top: DirtSprites.borderBottom,
        GroundTransitionShape.bottom: DirtSprites.borderTop,
        GroundTransitionShape.left: DirtSprites.borderRight,
        GroundTransitionShape.right: DirtSprites.borderLeft,

        GroundTransitionShape.topLeft: DirtSprites.borderBottomLeft,
        GroundTransitionShape.topRight: DirtSprites.borderBottomRight,
        GroundTransitionShape.bottomLeft: DirtSprites.borderTopLeft,
        GroundTransitionShape.bottomRight: DirtSprites.borderTopRight,
      },
    );
  }

  static GroundTransitionSpriteCatalog? dirtCorners(
    SpriteSheet? sheet,
  ) {
    if (sheet == null) return null;

    return GroundTransitionSpriteCatalog(
      sheet: sheet,
      sprites: {
        GroundTransitionShape.topLeft: DirtSprites.cornerTopLeft,
        GroundTransitionShape.topRight: DirtSprites.cornerTopRight,
        GroundTransitionShape.bottomLeft: DirtSprites.cornerBottomLeft,
        GroundTransitionShape.bottomRight: DirtSprites.cornerBottomRight,
      },
    );
  }


  // === WATER ===================

  static GroundTransitionSpriteCatalog? waterBorder(
    SpriteSheet? sheet,
  ) {
    if (sheet == null) return null;

    return GroundTransitionSpriteCatalog(
      sheet: sheet,
      sprites: {
        GroundTransitionShape.top: WaterSprites.borderBottom,
        GroundTransitionShape.bottom: WaterSprites.borderTop,
        GroundTransitionShape.left: WaterSprites.borderRight,
        GroundTransitionShape.right: WaterSprites.borderLeft,

        GroundTransitionShape.topLeft: WaterSprites.borderBottomLeft,
        GroundTransitionShape.topRight: WaterSprites.borderBottomRight,
        GroundTransitionShape.bottomLeft: WaterSprites.borderTopLeft,
        GroundTransitionShape.bottomRight: WaterSprites.borderTopRight,
      },
    );
  }

  static GroundTransitionSpriteCatalog? waterCorners(
    SpriteSheet? sheet,
  ) {
    if (sheet == null) return null;

    return GroundTransitionSpriteCatalog(
      sheet: sheet,
      sprites: {
        GroundTransitionShape.topLeft: WaterSprites.cornerTopLeft,
        GroundTransitionShape.topRight: WaterSprites.cornerTopRight,
        GroundTransitionShape.bottomLeft: WaterSprites.cornerBottomLeft,
        GroundTransitionShape.bottomRight: WaterSprites.cornerBottomRight,
      },
    );
  }
}
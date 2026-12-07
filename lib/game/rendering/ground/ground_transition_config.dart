import '../../world/tile.dart';


enum GroundTransitionDetection {
  border,
  corner,
}

enum GroundTransitionCatalogType {
  grassBorder,
  grassCorners,

  dirtBorder,
  dirtCorners,

  waterBorder,
  waterCorners,
}


class GroundTransitionConfig {
  final TileType source;
  final TileType target;

  final GroundTransitionDetection detection;
  final GroundTransitionCatalogType catalogType;

  const GroundTransitionConfig({
    required this.source,
    required this.target,
    required this.detection,
    required this.catalogType,
  });
}


class GroundTransitionConfigs {
  static const List<GroundTransitionConfig> all = [

    // === GRASS / DIRT ==============

    // Corner DIRT sur fond GRASS
    GroundTransitionConfig(
      source: TileType.grass,
      target: TileType.dirt,
      detection: GroundTransitionDetection.corner,
      catalogType: GroundTransitionCatalogType.dirtCorners,
    ),

    // Bordure GRASS sur fond DIRT
    GroundTransitionConfig(
      source: TileType.grass,
      target: TileType.dirt,
      detection: GroundTransitionDetection.border,
      catalogType: GroundTransitionCatalogType.grassBorder,
    ),

    // Corner GRASS sur fond DIRT
    GroundTransitionConfig(
      source: TileType.dirt,
      target: TileType.grass,
      detection: GroundTransitionDetection.corner,
      catalogType: GroundTransitionCatalogType.grassCorners,
    ),

    /*
    // Bordure DIRT sur fond GRASS
    GroundTransitionConfig(
      source: TileType.dirt,
      target: TileType.grass,
      detection: GroundTransitionDetection.border,
      catalogType: GroundTransitionCatalogType.dirtBorder,
    ),
    */
    

    // === GRASS / WATER ==============

    
    // Corner WATER sur fond GRASS
    GroundTransitionConfig(
      source: TileType.grass,
      target: TileType.water,
      detection: GroundTransitionDetection.corner,
      catalogType: GroundTransitionCatalogType.grassCorners,
    ),

    /*
    // Bordure GRASS sur fond WATER
    GroundTransitionConfig(
      source: TileType.grass,
      target: TileType.water,
      detection: GroundTransitionDetection.border,
      catalogType: GroundTransitionCatalogType.grassBorder,
    ),
    */

    // Corner GRASS sur fond WATER
    GroundTransitionConfig(
      source: TileType.water,
      target: TileType.grass,
      detection: GroundTransitionDetection.corner,
      catalogType: GroundTransitionCatalogType.grassCorners,
    ),

    // Bordure WATER sur fond GRASS
    GroundTransitionConfig(
      source: TileType.grass,
      target: TileType.water,
      detection: GroundTransitionDetection.border,
      catalogType: GroundTransitionCatalogType.grassBorder,
    ),


    // === DIRT / WATER ==============

    // Corner WATER sur fond DIRT
    GroundTransitionConfig(
      source: TileType.dirt,
      target: TileType.water,
      detection: GroundTransitionDetection.corner,
      catalogType: GroundTransitionCatalogType.dirtCorners,
    ),

    // Bordure DIRT sur fond WATER
    GroundTransitionConfig(
      source: TileType.dirt,
      target: TileType.water,
      detection: GroundTransitionDetection.border,
      catalogType: GroundTransitionCatalogType.dirtBorder,
    ),

    // Corner DIRT sur fond WATER
    GroundTransitionConfig(
      source: TileType.water,
      target: TileType.dirt,
      detection: GroundTransitionDetection.corner,
      catalogType: GroundTransitionCatalogType.dirtCorners,
    ),

    /*
    // Bordure WATER sur fond DIRT
    GroundTransitionConfig(
      source: TileType.water,
      target: TileType.dirt,
      detection: GroundTransitionDetection.border,
      catalogType: GroundTransitionCatalogType.waterBorder,
    ),
    */
  ];
}
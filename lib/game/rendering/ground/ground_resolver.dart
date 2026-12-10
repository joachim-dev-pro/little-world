// ======================================================

  // MAIN SYSTEM :
  //    Choisit le sprite à afficher

// ======================================================




import 'package:flutter/material.dart';

import 'package:little_world/game/rendering/ground/ground_constants.dart';
import 'package:little_world/game/rendering/ground/ground_neighbor_mask.dart';
import 'package:little_world/game/rendering/ground/ground_transition_set.dart';

import 'package:little_world/game/assets/sprites/ground/ground_sprites.dart';

import 'package:little_world/game/world/tile.dart';
import 'package:little_world/game/world/game_map.dart';




class GroundResolver {
  GroundResolver(this.map);

  final GameMap map;

  /// Range de sprites sans variante (en %)
  static const int baseWeight = 95;

  /// Clé : (terrain haut, terrain bas)
  static final Map<(TileType, TileType), TransitionSet> _transitions = {

    (TileType.grass, TileType.dirt): TransitionSet(
      borderTop: GroundSprites.gdBorderTop,
      borderBottom: GroundSprites.gdBorderBottom,
      borderLeft: GroundSprites.gdBorderLeft,
      borderRight: GroundSprites.gdBorderRight,
      extTopL: GroundSprites.gdExtCornerTopL,
      extTopR: GroundSprites.gdExtCornerTopR,
      extBottomL: GroundSprites.gdExtCornerBottomL,
      extBottomR: GroundSprites.gdExtCornerBottomR,
      intTopL: GroundSprites.gdIntCornerTopL,
      intTopR: GroundSprites.gdIntCornerTopR,
      intBottomL: GroundSprites.gdIntCornerBottomL,
      intBottomR: GroundSprites.gdIntCornerBottomR,
    ),

    (TileType.grass, TileType.water): TransitionSet(
      borderTop: GroundSprites.gwBorderTop,
      borderBottom: GroundSprites.gwBorderBottom,
      borderLeft: GroundSprites.gwBorderLeft,
      borderRight: GroundSprites.gwBorderRight,
      extTopL: GroundSprites.gwExtCornerTopL,
      extTopR: GroundSprites.gwExtCornerTopR,
      extBottomL: GroundSprites.gwExtCornerBottomL,
      extBottomR: GroundSprites.gwExtCornerBottomR,
      intTopL: GroundSprites.gwIntCornerTopL,
      intTopR: GroundSprites.gwIntCornerTopR,
      intBottomL: GroundSprites.gwIntCornerBottomL,
      intBottomR: GroundSprites.gwIntCornerBottomR,
    ),

    (TileType.water, TileType.dirt): TransitionSet(
      borderTop: GroundSprites.wdBorderTop,
      borderBottom: GroundSprites.wdBorderBottom,
      borderLeft: GroundSprites.wdBorderLeft,
      borderRight: GroundSprites.wdBorderRight,
      extTopL: GroundSprites.wdExtCornerTopL,
      extTopR: GroundSprites.wdExtCornerTopR,
      extBottomL: GroundSprites.wdExtCornerBottomL,
      extBottomR: GroundSprites.wdExtCornerBottomR,
      intTopL: GroundSprites.wdIntCornerTopL,
      intTopR: GroundSprites.wdIntCornerTopR,
      intBottomL: GroundSprites.wdIntCornerBottomL,
      intBottomR: GroundSprites.wdIntCornerBottomR,
    ),
  };


  static final Map<TileType, List<Rect>> _fullTiles = {
    TileType.grass: [
      GroundSprites.grass,
      GroundSprites.grassVariant1,
      GroundSprites.grassVariant2,
      GroundSprites.grassVariant3,
    ],
    TileType.dirt: [
      GroundSprites.dirt,
      GroundSprites.dirtVariant1,
      GroundSprites.dirtVariant2,
      GroundSprites.dirtVariant3,
    ],
    TileType.water: [
      GroundSprites.water,
      GroundSprites.waterVariant1,
      GroundSprites.waterVariant2,
      GroundSprites.waterVariant3,
    ],
  };


  /// Terrains inférieurs, du plus proche au plus lointain
  static final Map<TileType, List<TileType>> _lowerTerrains = {
    for (final type in TileType.values)
      type: TileType.values.where((t) => t.layer < type.layer).toList()
        ..sort((a, b) => b.layer.compareTo(a.layer)),
  };
  
  static List<TileType> lowerTerrains(TileType type) => _lowerTerrains[type]!;


  /// Recherche un sprite de transition
  static Rect? transitionFor(
    TileType upper,
    TileType lower,
    int sides,
    int diagonals,
  ) {
    return _transitions[(upper, lower)]?.pick(sides, diagonals);
  }


  Rect resolve(int x, int y) {
    final self = map.tileAt(x, y);
    final neighbors = GroundNeighborMask(map, x, y);

    for (final lower in lowerTerrains(self)) {
      final sprite = transitionFor(
        self,
        lower,
        neighbors.sides(lower),
        neighbors.diagonals(lower),
      );

      if (sprite != null) return sprite;
    }

    return fullTile(self, x, y);
  }


  Rect fullTile(TileType type, int x, int y) {
    final sprites = _fullTiles[type]!;
    final hash = _hash(x, y);

    if (hash % 100 < baseWeight) return sprites[0];

    return sprites[1 + (hash >> 8) % (sprites.length - 1)];
  }


  static int _hash(int x, int y) {
    var h = (x * 73856093) ^ (y * 19349663);
    h = (h ^ (h >> 13)) & 0x7fffffff;
    h = (h * 1274126177) & 0x7fffffff;
    return h ^ (h >> 16);
  }

}
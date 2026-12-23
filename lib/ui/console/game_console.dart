import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:little_world/game/rendering/game_painter.dart';


abstract final class ConsoleTheme {
  // Coque
  static const shellLight = Color(0xFFE2DFD3);
  static const shell = Color(0xFFD3D0C4);
  static const shellEdge = Color(0xFFB9B6AA);
  static const groove = Color(0xFFA9A69A);

  // Cadre de l'écran
  static const bezel = Color(0xFF39413F);
  static const bezelText = Color(0xFF8C9A96);
  static const led = Color(0xFFD9473F);

  // Texte imprimé
  static const print = Color(0xFF5F5B73);

  // Commandes
  static const dpad = Color(0xFF2B2E36);
  static const dpadHighlight = Color(0xFF454A57);
  static const buttonLight = Color(0xFFB23B5A);
  static const buttonDark = Color(0xFF8E2F4A);
  static const buttonPressedLight = Color(0xFF8E2F4A);
  static const buttonPressedDark = Color(0xFF6E2036);
  static const pill = Color(0xFF8C8A93);
}



// =========================
// GAME CONSOLE
// =========================

class GameConsole extends StatelessWidget {
  const GameConsole({
    super.key,
    required this.display,
    required this.controls,
    //this.dialogue,
    this.secondaryScreen,

    this.title = 'LITTLE WORLD',

    this.virtualSize = const Size(
      GamePainter.virtualWidth,
      GamePainter.virtualHeight,
    ),
    this.maxDisplayWidth,
    this.maxDisplayHeight,
    this.pixelPerfect = true,

    this.maxContentWidth = 480,
    this.shellPadding = 16,
    this.bezelPadding = 14,

    this.minControlsHeight = 240,
    this.idealControlsHeight = 320,

    //this.dialogueHeight = 180,
    this.secondaryScreenHeight = 180,
  });


  // ---- Parametres

  // Widgets
  final Widget display;
  final Widget controls;
  //final Widget? dialogue;
  final Widget? secondaryScreen;
  final String title;

  // Ecran
  final Size virtualSize;
  final double? maxDisplayWidth;
  final double? maxDisplayHeight;
  final bool pixelPerfect;

  // Console
  final double maxContentWidth;
  final double shellPadding;
  final double bezelPadding;

  // Commandes
  final double minControlsHeight;
  final double idealControlsHeight;

  // Dialogue
  //final double dialogueHeight;
  final double secondaryScreenHeight;


  // ---- Dimensions internes

  static const double _bezelHeaderHeight = 20;
  static const double _titleHeight = 34;

  double get _fixedHeight =>
      shellPadding +
      bezelPadding * 2 +
      _bezelHeaderHeight +
      _titleHeight;


  // ---- Structure générale

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: ConsoleTheme.shell,
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                ConsoleTheme.shellLight,
                ConsoleTheme.shell,
              ],
            ),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final contentWidth = math.min(
                  constraints.maxWidth,
                  maxContentWidth,
                );
                final displaySize = _calculateDisplaySize(
                  contentWidth,
                  constraints.maxHeight,
                  dpr,
                );

                return Center(
                  child: SizedBox(
                    width: contentWidth,
                    height: constraints.maxHeight,
                    child: _buildLayout(displaySize),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }


  // ---- Disposition des éléments

  Widget _buildLayout(Size displaySize) {
    return Column(
      children: [
        SizedBox(height: shellPadding),

        // Ecran et cadre
        Padding(
          padding: EdgeInsets.symmetric(horizontal: shellPadding),
          child: _buildBezelBox(displaySize),
        ),

        // Nom de la console
        _buildTitle(),

        // Ecran secondaire
        SizedBox(
          height: secondaryScreenHeight,
          child: secondaryScreen != null
              ? _buildSecondaryScreen()
              : null,
        ),

        // Commandes ancrées en bas
        Expanded(
          child: _buildControls(),
        ),
      ],
    );
  }

  Widget _buildControls() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final controlsHeight = math.min(
          constraints.maxHeight,
          idealControlsHeight,
        );

        return Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              shellPadding,
              0,
              shellPadding,
              shellPadding / 2,
            ),
            child: SizedBox(
              width: double.infinity,
              height: controlsHeight,
              child: controls,
            ),
          ),
        );
      },
    );
  }


  // ---- Ecran et cadre

  Widget _buildBezelBox(Size displaySize) {
    return Center(
      child: Container(
        width: displaySize.width + bezelPadding * 2,
        padding: EdgeInsets.all(bezelPadding),
        decoration: const BoxDecoration(
          color: ConsoleTheme.bezel,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
            bottomLeft: Radius.circular(10),
            bottomRight: Radius.circular(34),
          ),
        ),
        child: Column(
          children: [
            _buildBezelHeader(),

            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: SizedBox.fromSize(
                size: displaySize,
                child: display,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBezelHeader() {
    return SizedBox(
      height: _bezelHeaderHeight,
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: ConsoleTheme.led,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: ConsoleTheme.led.withValues(alpha: 0.6),
                  blurRadius: 4,
                ),
              ],
            ),
          ),

          const SizedBox(width: 6),

          const Text(
            'BATTERY',
            style: TextStyle(
              color: ConsoleTheme.bezelText,
              fontSize: 7,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }


  // ---- Titre de la console

  Widget _buildTitle() {
    return SizedBox(
      height: _titleHeight,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: shellPadding + 4),
        child: Row(
          children: [
            Expanded(child: _buildTitleStripes()),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                title,
                style: const TextStyle(
                  color: ConsoleTheme.print,
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                  fontStyle: FontStyle.italic,
                  letterSpacing: 1.5,
                ),
              ),
            ),

            Expanded(child: _buildTitleStripes()),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleStripes() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(height: 2, color: ConsoleTheme.print),
        const SizedBox(height: 3),
        Container(height: 2, color: ConsoleTheme.print),
      ],
    );
  }

  // ---- Dialogue

  Widget _buildSecondaryScreen() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: shellPadding,
      ),
      child: secondaryScreen!,
    );
  }


  // ---- Taille de l'écran

  Size _calculateDisplaySize(
    double contentWidth,
    double availableHeight,
    double dpr,
  ) {
    final availW = math.max(
      0.0,
      math.min(
        contentWidth - shellPadding * 2 - bezelPadding * 2,
        maxDisplayWidth ?? double.infinity,
      ),
    );

    final displayHeight = math.max(
      0.0,
      math.min(
        availableHeight -
            _fixedHeight -
            minControlsHeight,
        maxDisplayHeight ?? double.infinity,
      ),
    );

    final scaleX = availW / virtualSize.width;
    final scaleY = displayHeight / virtualSize.height;

    final fitScale = math.min(scaleX, scaleY);

    final physicalScale = fitScale * dpr;

    final scale = pixelPerfect && physicalScale >= 1
        ? physicalScale.floorToDouble() / dpr
        : fitScale;

    return Size(
      virtualSize.width * scale,
      virtualSize.height * scale,
    );
  }
}
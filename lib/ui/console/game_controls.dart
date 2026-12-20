import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:little_world/game/input/game_input_controller.dart';

import 'game_console.dart';


/// Commandes tactiles : croix directionnelle à gauche, A/B en diagonale
/// à droite, Select/Start décoratifs en bas, grille de haut-parleur.
class GameControls extends StatelessWidget {
  const GameControls({
    super.key,
    required this.onPressed,
    required this.onReleased,
    this.haptics = true,
  });

  final ValueChanged<GameInput> onPressed;
  final ValueChanged<GameInput> onReleased;

  /// Léger retour haptique à chaque appui.
  final bool haptics;

  static const double _diagonal = 25 * math.pi / 180;
  static const double _hitPadding = 8;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;

        final dpadSize = math.min(math.min(w * 0.40, h * 0.62), 150.0);
        final buttonSize = math.min(math.min(w * 0.20, h * 0.28), 68.0);
        final extent = buttonSize + _hitPadding * 2;

        // Centre du groupe A/B, puis A en haut à droite et B en bas à gauche
        final groupX = w * 0.76;
        final groupY = h * 0.34;
        final dx = buttonSize * 0.65 * math.cos(_diagonal);
        final dy = buttonSize * 0.65 * math.sin(_diagonal);

        final aCenter = Offset(groupX + dx, groupY - dy);
        final bCenter = Offset(groupX - dx, groupY + dy);

        List<Widget> actionButton(GameInput input, Offset c, String label) {
          return [
            Positioned(
              left: c.dx - extent / 2,
              top: c.dy - extent / 2,
              width: extent,
              height: extent,
              child: _ActionButton(
                input: input,
                size: buttonSize,
                onPressed: onPressed,
                onReleased: onReleased,
                haptics: haptics,
              ),
            ),
            Positioned(
              left: c.dx - 14,
              top: c.dy + buttonSize / 2 + 4,
              width: 28,
              child: IgnorePointer(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: ConsoleTheme.print,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ];
        }

        return Stack(
          clipBehavior: Clip.none,
          children: [
            // Select / Start (décoratifs), inclinés comme sur la coque
            Align(
              alignment: const Alignment(-0.10, 0.80),
              child: Transform.rotate(
                angle: -_diagonal,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _pill('SELECT'),
                    const SizedBox(width: 16),
                    _pill('START'),
                  ],
                ),
              ),
            ),

            // Grille du haut-parleur
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 24, bottom: 18),
                child: Transform.rotate(
                  angle: 30 * math.pi / 180,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var i = 0; i < 6; i++)
                        Container(
                          width: 4,
                          height: 36,
                          margin: const EdgeInsets.symmetric(horizontal: 2.5),
                          decoration: BoxDecoration(
                            color: ConsoleTheme.groove,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),

            // Croix directionnelle
            Positioned(
              left: w * 0.03,
              top: h * 0.38 - dpadSize / 2,
              width: dpadSize,
              height: dpadSize,
              child: _DPad(
                size: dpadSize,
                onPressed: onPressed,
                onReleased: onReleased,
                haptics: haptics,
              ),
            ),

            // Boutons B puis A
            ...actionButton(GameInput.actionB, bCenter, 'B'),
            ...actionButton(GameInput.actionA, aCenter, 'A'),
          ],
        );
      },
    );
  }

  static Widget _pill(String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40,
          height: 10,
          decoration: BoxDecoration(
            color: ConsoleTheme.pill,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: ConsoleTheme.print,
            fontSize: 7,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }
}

// ==========================================
// CROIX DIRECTIONNELLE
// ==========================================

/// Un seul doigt pilote la croix : la direction dominante est la seule active
/// (pas de diagonales, adapté à un déplacement sur grille). Glisser le doigt
/// change de direction sans relâcher.
class _DPad extends StatefulWidget {
  const _DPad({
    required this.size,
    required this.onPressed,
    required this.onReleased,
    required this.haptics,
  });

  final double size;
  final ValueChanged<GameInput> onPressed;
  final ValueChanged<GameInput> onReleased;
  final bool haptics;

  @override
  State<_DPad> createState() => _DPadState();
}

class _DPadState extends State<_DPad> {
  int? _pointer;
  GameInput? _active;

  void _update(Offset local) {
    final r = widget.size / 2;
    final vx = (local.dx - r) / r;
    final vy = (local.dy - r) / r;

    GameInput? next;

    // Zone morte au centre
    if (math.sqrt(vx * vx + vy * vy) >= 0.2) {
      next = vx.abs() > vy.abs()
          ? (vx < 0 ? GameInput.left : GameInput.right)
          : (vy < 0 ? GameInput.up : GameInput.down);
    }

    _setActive(next);
  }

  void _setActive(GameInput? next) {
    if (next == _active) return;

    final previous = _active;
    setState(() => _active = next);

    if (previous != null) widget.onReleased(previous);

    if (next != null) {
      if (widget.haptics) HapticFeedback.selectionClick();
      widget.onPressed(next);
    }
  }

  void _end(PointerEvent e) {
    if (e.pointer != _pointer) return;
    _pointer = null;
    _setActive(null);
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.opaque,
      onPointerDown: (e) {
        if (_pointer != null) return;
        _pointer = e.pointer;
        _update(e.localPosition);
      },
      onPointerMove: (e) {
        if (e.pointer == _pointer) _update(e.localPosition);
      },
      onPointerUp: _end,
      onPointerCancel: _end,
      child: CustomPaint(
        size: Size.square(widget.size),
        painter: _DPadPainter(active: _active),
      ),
    );
  }
}

class _DPadPainter extends CustomPainter {
  _DPadPainter({required this.active});

  final GameInput? active;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final arm = s / 3;
    final radius = Radius.circular(arm * 0.28);

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(Rect.fromLTWH(0, arm, s, arm), radius))
      ..addRRect(RRect.fromRectAndRadius(Rect.fromLTWH(arm, 0, arm, s), radius));

    canvas.drawShadow(path, const Color(0xFF000000), 3, false);
    canvas.drawPath(path, Paint()..color = ConsoleTheme.dpad);

    // Bras enfoncé
    final pressedRect = switch (active) {
      GameInput.up => Rect.fromLTWH(arm, 0, arm, arm),
      GameInput.down => Rect.fromLTWH(arm, arm * 2, arm, arm),
      GameInput.left => Rect.fromLTWH(0, arm, arm, arm),
      GameInput.right => Rect.fromLTWH(arm * 2, arm, arm, arm),
      _ => null,
    };

    if (pressedRect != null) {
      canvas.save();
      canvas.clipPath(path);
      canvas.drawRect(pressedRect, Paint()..color = ConsoleTheme.dpadHighlight);
      canvas.restore();
    }

    // Flèches
    final arrowPaint = Paint()..color = ConsoleTheme.dpadHighlight;
    final t = arm * 0.2;

    _arrow(canvas, Offset(s / 2, arm / 2), 0, t, arrowPaint);
    _arrow(canvas, Offset(s - arm / 2, s / 2), math.pi / 2, t, arrowPaint);
    _arrow(canvas, Offset(s / 2, s - arm / 2), math.pi, t, arrowPaint);
    _arrow(canvas, Offset(arm / 2, s / 2), -math.pi / 2, t, arrowPaint);

    // Creux central
    canvas.drawCircle(
      Offset(s / 2, s / 2),
      arm * 0.28,
      Paint()..color = const Color(0xFF22252B),
    );
  }

  void _arrow(Canvas canvas, Offset c, double angle, double t, Paint paint) {
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(angle);
    canvas.drawPath(
      Path()
        ..moveTo(0, -t)
        ..lineTo(-t, t * 0.7)
        ..lineTo(t, t * 0.7)
        ..close(),
      paint,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DPadPainter oldDelegate) =>
      oldDelegate.active != active;
}

// ==========================================
// BOUTONS A / B
// ==========================================

class _ActionButton extends StatefulWidget {
  const _ActionButton({
    required this.input,
    required this.size,
    required this.onPressed,
    required this.onReleased,
    required this.haptics,
  });

  final GameInput input;
  final double size;
  final ValueChanged<GameInput> onPressed;
  final ValueChanged<GameInput> onReleased;
  final bool haptics;

  @override
  State<_ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<_ActionButton> {
  int? _pointer;
  bool _pressed = false;

  void _set(bool pressed) {
    if (_pressed == pressed) return;
    setState(() => _pressed = pressed);

    if (pressed) {
      if (widget.haptics) HapticFeedback.lightImpact();
      widget.onPressed(widget.input);
    } else {
      widget.onReleased(widget.input);
    }
  }

  void _end(PointerEvent e) {
    if (e.pointer != _pointer) return;
    _pointer = null;
    _set(false);
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.opaque,
      onPointerDown: (e) {
        if (_pointer != null) return;
        _pointer = e.pointer;
        _set(true);
      },
      onPointerUp: _end,
      onPointerCancel: _end,
      child: Center(
        child: Transform.translate(
          offset: Offset(0, _pressed ? 2 : 0),
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                center: const Alignment(-0.3, -0.4),
                colors: _pressed
                    ? const [
                        ConsoleTheme.buttonPressedLight,
                        ConsoleTheme.buttonPressedDark,
                      ]
                    : const [
                        ConsoleTheme.buttonLight,
                        ConsoleTheme.buttonDark,
                      ],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: _pressed ? 0.25 : 0.35),
                  blurRadius: _pressed ? 2 : 5,
                  offset: Offset(0, _pressed ? 1 : 3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}







// ====================
// ANCIEN CODE IDI ===
// =================//


/*
import 'package:flutter/material.dart';
import 'package:little_world/game/input/game_input_controller.dart';
import 'package:little_world/ui/controls/action_buttons.dart';
import 'package:little_world/ui/controls/virtual_dpad.dart';


class GameControls extends StatelessWidget{
  final ValueChanged<GameInput> onPressed;
  final ValueChanged<GameInput> onReleased;

  const GameControls({
    super.key,
    required this.onPressed,
    required this.onReleased,
  });


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            VirtualDpad(
              onPressed: onPressed,
              onReleased: onReleased,
            ),

            ActionButtons(
              onPressed: onPressed,
              onReleased: onReleased,
            ),
          ],
        ),
      ),
    );
  }
}
*/
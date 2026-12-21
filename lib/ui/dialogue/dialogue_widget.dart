import 'package:flutter/material.dart';
import 'package:little_world/game/systems/dialogue/dialogue_choice.dart';


class DialogueWidget extends StatefulWidget {
  final String speakerName;
  final String text;
  final List<DialogueChoice> choices;
  final int selectedChoiceIndex;

  final VoidCallback onContinue;
  final void Function(DialogueChoice choice) onSelectChoice;

  const DialogueWidget({
    super.key,
    required this.speakerName,
    required this.text,
    this.choices = const [],
    this.selectedChoiceIndex = 0,
    required this.onContinue,
    required this.onSelectChoice,
  });

  @override
  State<DialogueWidget> createState() => DialogueWidgetState();
}




class DialogueWidgetState extends State<DialogueWidget>
    with SingleTickerProviderStateMixin {

  // Couleurs
  static const _background = Color(0xFF253D35);
  static const _border = Color(0xFFD8C49A);
  static const _button = Color(0xFF365548);
  static const _textColor = Colors.white;

  // Animation
  late final AnimationController _animationController;
  late final Animation<double> _chevronAnimation;

  int _textOffset = 0;
  int _pageEnd = 0;

  static const double _choicesHeight = 65;

  final ScrollController _choiceScrollController = ScrollController();
  final List<GlobalKey> _choiceKeys = [];

  bool get isShowingChoices =>
      widget.choices.isNotEmpty &&
      _pageEnd >= widget.text.length;



  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..repeat(reverse: true);

    _chevronAnimation = Tween<double>(
      begin: 0,
      end: 4,
    ).animate(CurvedAnimation(
          parent: _animationController,
          curve: Curves.easeInOut
    ));

    _choiceKeys.addAll(
      List.generate(widget.choices.length, (_) => GlobalKey()),
    );
  }


  @override
  void dispose() {
    _animationController.dispose();
    _choiceScrollController.dispose();
    super.dispose();
  }


  void continueDialogue() {
    _handleContinue();
  }

  void _handleContinue() {
    if (_pageEnd < widget.text.length) {
      setState(() {_textOffset = _pageEnd;});
    }
    else {
      if (widget.choices.isNotEmpty) return;
      widget.onContinue();
    }
  }


void _scrollToSelectedChoice() {
  final index = widget.selectedChoiceIndex;
  if (index < 0 || index >= _choiceKeys.length) return;

  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted) return;

    final context = _choiceKeys[index].currentContext;
    if (context == null) return;

    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      alignment: 0.5,
    );
  });
}


  int _calculatePageEnd({
    required String text,
    required double width,
    required double height,
  }) {
    if (_textOffset >= text.length) return text.length;

    final remainingText = text.substring(_textOffset);

    final textPainter = TextPainter(
      text: TextSpan(
        text: remainingText,
        style: const TextStyle(fontSize: 14, height: 1.3),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout(maxWidth: width);

    final lines = textPainter.computeLineMetrics();
    double usedHeight = 0;
    int end = _textOffset;

    for (final line in lines) {
      if (usedHeight + line.height > height) break;

      final lineCenter = usedHeight + line.height / 2;

      final position = textPainter.getPositionForOffset(
        Offset(width, lineCenter),
      );

      final lineBoundary = textPainter.getLineBoundary(position);

      usedHeight += line.height;

      final lineEnd = _textOffset + lineBoundary.end;

      if (lineEnd > end) end = lineEnd;
    }

    // Supprime les espaces au debut de la prochaine page
    while (end < text.length && text[end] == ' ') {
      end++;
    }

    // Garantit une progression meme si une ligne est trop haute
    if (end <= _textOffset) {
      final lineBoundary = textPainter.getLineBoundary(
        const TextPosition(offset: 0),
      );

      end = _textOffset + lineBoundary.end;
    }

    return end.clamp(_textOffset, text.length);
  }


  @override
  void didUpdateWidget(covariant DialogueWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.text != widget.text) {
      _textOffset = 0;
      _pageEnd = 0;

      if (_choiceScrollController.hasClients) {
        _choiceScrollController.jumpTo(0);
      }
    }

    if (oldWidget.choices.length != widget.choices.length) {
      _choiceKeys
        ..clear()
        ..addAll(
          List.generate(widget.choices.length, (_) => GlobalKey()),
        );
    }

    if (oldWidget.selectedChoiceIndex != widget.selectedChoiceIndex) {
      _scrollToSelectedChoice();
    }
  }


  @override
  Widget build(BuildContext context) {
    final hasChoices = widget.choices.isNotEmpty;
    final isTextComplete = _pageEnd >= widget.text.length;

    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _background,
        border: Border.all(
          color: _border,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          // Speaker name
          Text(
            widget.speakerName,
            style: const TextStyle(
              color: _border,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          // Main text zone
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                _pageEnd = _calculatePageEnd(
                  text: widget.text,
                  width: constraints.maxWidth,
                  height: constraints.maxHeight - 1 * 18,
                );

                return Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    widget.text.substring(_textOffset, _pageEnd),
                    style: const TextStyle(
                      color: _textColor,
                      fontSize: 14,
                      height: 1.3,
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          // Footer zone
          if (hasChoices && isTextComplete) ...[
            SizedBox(
              height: _choicesHeight,
              child: ListView(
                controller: _choiceScrollController,
                padding: EdgeInsets.zero,
                children: List.generate(widget.choices.length, (index) {
                  final choice = widget.choices[index];
                  final isSelected = index == widget.selectedChoiceIndex;

                  return Padding(
                    key: _choiceKeys[index],
                    padding: const EdgeInsets.only(bottom: 5),
                    child: SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () => widget.onSelectChoice(choice),
                        style: TextButton.styleFrom(
                          alignment: Alignment.centerLeft,
                          foregroundColor: isSelected ? _border : _textColor,
                          backgroundColor: isSelected
                              ? const Color(0xFF496C58)
                              : _button,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                            side: BorderSide(
                              color: isSelected ? _border : Colors.transparent,
                              width: 1,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isSelected
                                  ? Icons.arrow_right
                                  : Icons.arrow_right_alt,
                            ),

                            const SizedBox(width: 6),

                            Expanded(
                              child: Text(
                                choice.text,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          
                          
                          
                      ),
                    ),
                  );
                }),

              ),
            ),

          ] else ...[
            SizedBox(
              height: _choicesHeight,
              child: Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: _handleContinue,
                  style: TextButton.styleFrom(
                    foregroundColor: _border,
                    backgroundColor: _button,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Suivant',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(width: 6),

                      AnimatedBuilder(
                        animation: _chevronAnimation,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(0, _chevronAnimation.value),
                            child: child,
                          );
                        },
                        child: const Icon(
                          Icons.keyboard_arrow_down,
                          size: 18,
                          color: _border,
                        ),
                      ),
                    ],
                  ),
                  
                  
                ),
              ),
            ),
          ],

        ],
      ),
    );
  }
}
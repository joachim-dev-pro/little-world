import 'package:flutter/material.dart';


class GameConsole extends StatelessWidget{
  final Widget display;
  final Widget controls;


  const GameConsole({
    super.key,
    required this.display,
    required this.controls,
  });


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF172C27),

      body: SafeArea(
        child: LayoutBuilder(
          builder: ((context, constraints) {
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 560,
                ),

                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),

                  child: Column(
                    children: [
                      const Spacer(),

                      // ECRAN === //
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          color: const Color(0xFF263D37),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xFF49645A),
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),

                        child: AspectRatio(
                          aspectRatio: 16 / 9,

                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: display,
                          ),
                        ),
                      ),

                      const Spacer(),

                      // COMMANDES === //
                      controls,
                    ],
                  ),
                ),
              ),
            );
          }),
        ),


        /*child: Column(
          children: [
            Expanded(
              child: Center(
                child: display,
              ),
            ),

            controls,
          ],
        ),
        */
      ),
    );
  }
}
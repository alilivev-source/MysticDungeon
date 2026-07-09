import 'package:flutter/material.dart';

import '../game/dungeon_game.dart';

class PauseOverlay extends StatelessWidget {
  final DungeonGame game;
  final VoidCallback onExitToMenu;

  const PauseOverlay({
    super.key,
    required this.game,
    required this.onExitToMenu,
  });

  @override
  Widget build(BuildContext context) {
    return _overlay(
      title: "Paused",
      button: "Resume",
      action: () {
        game.overlays.remove('pause');
        game.resumeEngine();
      },
      secondButton: "Exit",
      secondAction: onExitToMenu,
    );
  }
}


class GameOverOverlay extends StatelessWidget {
  final DungeonGame game;
  final VoidCallback onExitToMenu;

  const GameOverOverlay({
    super.key,
    required this.game,
    required this.onExitToMenu,
  });

  @override
  Widget build(BuildContext context) {
    return _overlay(
      title: "Game Over",
      button: "Back Menu",
      action: onExitToMenu,
    );
  }
}


class VictoryOverlay extends StatelessWidget {
  final DungeonGame game;
  final VoidCallback onExitToMenu;

  const VictoryOverlay({
    super.key,
    required this.game,
    required this.onExitToMenu,
  });

  @override
  Widget build(BuildContext context) {
    return _overlay(
      title: "Victory!",
      button: "Back Menu",
      action: onExitToMenu,
    );
  }
}


Widget _overlay({
  required String title,
  required String button,
  required VoidCallback action,
  String? secondButton,
  VoidCallback? secondAction,
}) {
  return Center(
    child: Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),

          ElevatedButton(
            onPressed: action,
            child: Text(button),
          ),

          if (secondButton != null)
            ElevatedButton(
              onPressed: secondAction,
              child: Text(secondButton),
            ),
        ],
      ),
    ),
  );
}

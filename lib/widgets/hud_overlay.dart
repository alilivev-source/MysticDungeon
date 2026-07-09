import 'package:flutter/material.dart';
import 'package:flame/game.dart';

import '../game/dungeon_game.dart';

class HudOverlay extends StatelessWidget {
  final DungeonGame game;

  const HudOverlay({
    super.key,
    required this.game,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 30,
      left: 20,
      right: 20,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _infoBox(
            icon: Icons.favorite,
            text: "HP",
          ),

          _infoBox(
            icon: Icons.monetization_on,
            text: "Coins",
          ),

          IconButton(
            onPressed: () {
              game.pauseEngine();
              game.overlays.add('pause');
            },
            icon: const Icon(
              Icons.pause_circle,
              color: Colors.white,
              size: 38,
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoBox({
    required IconData icon,
    required String text,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.white,
          ),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

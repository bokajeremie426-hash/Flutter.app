import 'package:flutter/material.dart';
import 'package:my_first_app/theme/app_theme.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

  static const _games = [
    _GameData('Culture Générale', 'Testez vos connaissances sur la Côte d\'Ivoire', '🌍', Color(0xFF4A148C), 'DÉBUTANT', 50),
    _GameData('Jeux de Découverte', 'Explorez au travers d\'énigmes culturelles',    '🔍', Color(0xFF0D47A1), 'INTERMÉDIAIRE', 100),
    _GameData('Dessins Animés',     'Animations pour apprendre en s\'amusant',        '🎬', Color(0xFFBF360C), 'TOUS NIVEAUX', 30),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.bgGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildAppBar(context),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDailyChallenge(),
                      const SizedBox(height: 24),
                      const Text(
                        'Catégories de jeux',
                        style: TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 14),
                      ..._games.map((g) => _buildGameCard(g)).toList(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppTheme.surfaceLight,
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.gold.withOpacity(0.3)),
              ),
              child: const Icon(Icons.arrow_back, color: AppTheme.textPrimary, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          const Text('Jeux', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w800, fontSize: 18)),
          const Spacer(),
          // Token counter
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.surfaceLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.gold.withOpacity(0.4)),
            ),
            child: const Row(
              children: [
                Text('🪙', style: TextStyle(fontSize: 14)),
                SizedBox(width: 5),
                Text('1200', style: TextStyle(color: AppTheme.gold, fontWeight: FontWeight.w800, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyChallenge() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF8B6914), Color(0xFF5C4400)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppTheme.gold.withOpacity(0.5), width: 1.5),
        boxShadow: [BoxShadow(color: AppTheme.gold.withOpacity(0.2), blurRadius: 20)],
      ),
      child: Row(
        children: [
          const Text('⚡', style: TextStyle(fontSize: 42)),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('DÉFI DU JOUR', style: TextStyle(color: AppTheme.gold, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 1)),
                SizedBox(height: 4),
                Text('Quiz Bété Avancé', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                SizedBox(height: 2),
                Text('Récompense : +50 🪙 & un badge', style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('JOUER', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 1)),
          ),
        ],
      ),
    );
  }

  Widget _buildGameCard(_GameData game) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceLight,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: game.color.withOpacity(0.3), width: 1.2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Column(
          children: [
            // Colored top band
            Container(
              height: 6,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [game.color, game.color.withOpacity(0.6)]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: game.color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: game.color.withOpacity(0.3)),
                    ),
                    child: Center(child: Text(game.emoji, style: const TextStyle(fontSize: 32))),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: game.color.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(game.level, style: TextStyle(color: game.color, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
                        ),
                        const SizedBox(height: 6),
                        Text(game.title, style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w800, fontSize: 16)),
                        const SizedBox(height: 4),
                        Text(game.description, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12, height: 1.3)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Row(
                children: [
                  const Icon(Icons.monetization_on_rounded, color: AppTheme.gold, size: 16),
                  const SizedBox(width: 4),
                  Text('+${game.reward} jetons', style: const TextStyle(color: AppTheme.gold, fontSize: 12, fontWeight: FontWeight.w600)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [game.color, game.color.withOpacity(0.7)]),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: game.color.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 4))],
                    ),
                    child: const Text('JOUER', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 1)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GameData {
  final String title, description, emoji, level;
  final Color color;
  final int reward;
  const _GameData(this.title, this.description, this.emoji, this.color, this.level, this.reward);
}
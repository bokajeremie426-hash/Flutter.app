import 'package:flutter/material.dart';
import 'package:my_first_app/theme/app_theme.dart';

class StoriesScreen extends StatelessWidget {
  const StoriesScreen({super.key});

  static const _stories = [
    _StoryData('Le Chasseur et la Panthère', 'Texte & Vidéo', true, '🐆', Color(0xFFBF360C)),
    _StoryData('L\'origine du masque Gla',   'Texte',         false, '🎭', Color(0xFF4A148C)),
    _StoryData('La danse du Tématé',          'Vidéo',         true,  '💃', Color(0xFF1B5E20)),
    _StoryData('La reine Pokou',              'Texte & Vidéo', true,  '👑', Color(0xFF0D47A1)),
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
                      _buildFeaturedBanner(),
                      const SizedBox(height: 24),
                      const Text(
                        'Légendes Bété',
                        style: TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 14),
                      ..._stories.map((s) => _buildStoryCard(s)).toList(),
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
          const Text('Histoires', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w800, fontSize: 18)),
        ],
      ),
    );
  }

  Widget _buildFeaturedBanner() {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6B3A00), Color(0xFF3D1F00)],
        ),
        border: Border.all(color: AppTheme.gold.withOpacity(0.3), width: 1.5),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 20,
            top: 0,
            bottom: 0,
            child: Center(child: const Text('📜', style: TextStyle(fontSize: 70))),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.gold.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppTheme.gold.withOpacity(0.5)),
                  ),
                  child: const Text('NOUVEAU', style: TextStyle(color: AppTheme.gold, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1)),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Histoire du mois',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 4),
                const Text(
                  'La légende du roi Gbagba',
                  style: TextStyle(color: AppTheme.textSecondary, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryCard(_StoryData story) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceLight,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: story.color.withOpacity(0.25), width: 1.2),
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: story.color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: story.color.withOpacity(0.3)),
            ),
            child: Center(child: Text(story.emoji, style: const TextStyle(fontSize: 26))),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(story.title, style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: story.color.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(story.format, style: TextStyle(color: story.color, fontSize: 11, fontWeight: FontWeight.w600)),
                    ),
                    if (story.canDownload) ...[
                      const SizedBox(width: 6),
                      const Icon(Icons.download_outlined, color: AppTheme.successLight, size: 14),
                    ],
                  ],
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppTheme.gold.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.play_arrow_rounded, color: AppTheme.gold, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}

class _StoryData {
  final String title, format, emoji;
  final bool canDownload;
  final Color color;
  const _StoryData(this.title, this.format, this.canDownload, this.emoji, this.color);
}
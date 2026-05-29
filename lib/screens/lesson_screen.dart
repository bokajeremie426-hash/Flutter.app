import 'package:flutter/material.dart';
import 'package:my_first_app/theme/app_theme.dart';

class LessonScreen extends StatefulWidget {
  const LessonScreen({super.key});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _cardController;
  late Animation<double> _cardAnim;

  final List<Map<String, dynamic>> _lessonData = [
    {'word': 'Boh', 'translation': 'Banane', 'pronunciation': '/bo/', 'emoji': '🍌', 'color': Color(0xFFF9A825)},
    {'word': 'Soko', 'translation': 'Orange', 'pronunciation': '/so.ko/', 'emoji': '🍊', 'color': Color(0xFFE65100)},
    {'word': 'Plê', 'translation': 'Avocat', 'pronunciation': '/ple/', 'emoji': '🥑', 'color': Color(0xFF2E7D32)},
  ];

  @override
  void initState() {
    super.initState();
    _cardController = AnimationController(duration: const Duration(milliseconds: 400), vsync: this);
    _cardAnim = CurvedAnimation(parent: _cardController, curve: Curves.easeOutBack);
    _cardController.forward();
  }

  @override
  void dispose() {
    _cardController.dispose();
    super.dispose();
  }

  void _nextWord() {
    _cardController.reset();
    if (_currentIndex < _lessonData.length - 1) {
      setState(() => _currentIndex++);
      _cardController.forward();
    } else {
      Navigator.pushReplacementNamed(context, '/quiz');
    }
  }

  @override
  Widget build(BuildContext context) {
    final word = _lessonData[_currentIndex];
    final color = word['color'] as Color;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.bgGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              _buildProgress(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const Spacer(),
                      ScaleTransition(
                        scale: _cardAnim,
                        child: _buildWordCard(word, color),
                      ),
                      const SizedBox(height: 28),
                      _buildAudioButton(),
                      const Spacer(),
                      _buildNextButton(),
                      const SizedBox(height: 24),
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppTheme.surfaceLight,  // Fond blanc au lieu de surfaceDark
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.gold.withOpacity(0.3)),
              ),
              child: const Icon(Icons.close, color: AppTheme.textPrimary, size: 20),  // Icône brune au lieu de blanche
            ),
          ),
          const SizedBox(width: 16),
          const Text(
            'Leçon · Les Fruits',
            style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w800, fontSize: 16),  // Texte brun
          ),
        ],
      ),
    );
  }

  Widget _buildProgress() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Mot ${_currentIndex + 1} sur ${_lessonData.length}',
                style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
              ),
              Text(
                '${((_currentIndex + 1) / _lessonData.length * 100).round()}%',
                style: const TextStyle(color: AppTheme.gold, fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: (_currentIndex + 1) / _lessonData.length,
              minHeight: 8,
              backgroundColor: AppTheme.surfaceMedium,
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.gold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWordCard(Map<String, dynamic> word, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.surfaceLight,  // Fond blanc
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: color.withOpacity(0.4), width: 1.5),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.15), blurRadius: 30, spreadRadius: 2),
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 110,
            height: 110,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.15),
              border: Border.all(color: color.withOpacity(0.4), width: 2),
              boxShadow: [BoxShadow(color: color.withOpacity(0.2), blurRadius: 20)],
            ),
            child: Center(child: Text(word['emoji'], style: const TextStyle(fontSize: 52))),
          ),
          const SizedBox(height: 28),
          Text(
            word['word'],
            style: TextStyle(
              fontSize: 44,
              fontWeight: FontWeight.w900,
              color: color,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.surfaceMedium,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              word['pronunciation'],
              style: const TextStyle(
                fontSize: 16,
                color: AppTheme.textSecondary,
                fontStyle: FontStyle.italic,
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Divider(color: Colors.black.withOpacity(0.08)),
          const SizedBox(height: 16),
          const Text('Traduction', style: TextStyle(color: AppTheme.textMuted, fontSize: 12, letterSpacing: 1)),
          const SizedBox(height: 6),
          Text(
            word['translation'],
            style: const TextStyle(fontSize: 26, color: AppTheme.textPrimary, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }

  Widget _buildAudioButton() {
    return GestureDetector(
      onTap: () {
        // TODO: play audio
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.primaryColor.withOpacity(0.15),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: AppTheme.primaryColor.withOpacity(0.5)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.volume_up_rounded, color: AppTheme.primaryColor, size: 22),
            const SizedBox(width: 10),
            Text(
              'Écouter la prononciation',
              style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.w700, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNextButton() {
    final isLast = _currentIndex == _lessonData.length - 1;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: AppTheme.goldGradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: AppTheme.gold.withOpacity(0.35), blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: ElevatedButton(
        onPressed: _nextWord,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: const Color(0xFF3D1F00),
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Text(
          isLast ? 'PASSER AU QUIZ →' : 'MOT SUIVANT →',
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 1),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:my_first_app/theme/app_theme.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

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
                  child: Column(
                    children: [
                      _buildHeroHeader(),
                      _buildHistorySection(),
                      _buildLessonsSection(context),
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
                color: AppTheme.surfaceDark,
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.gold.withOpacity(0.3)),
              ),
              child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          const Text(
            'Langue Bété',
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.success.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.successLight.withOpacity(0.4)),
            ),
            child: const Row(
              children: [
                Icon(Icons.download_outlined, color: AppTheme.successLight, size: 16),
                SizedBox(width: 4),
                Text('Hors-ligne', style: TextStyle(color: AppTheme.successLight, fontSize: 11, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroHeader() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6B3A00), Color(0xFF3D1F00)],
        ),
        border: Border.all(color: AppTheme.gold.withOpacity(0.3), width: 1.5),
      ),
      child: Stack(
        children: [
          // Decorative pattern
          Positioned.fill(
            child: CustomPaint(painter: _DiamondPatternPainter()),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppTheme.goldGradient,
                    boxShadow: [BoxShadow(color: AppTheme.gold.withOpacity(0.4), blurRadius: 20)],
                  ),
                  child: const Center(child: Text('🌿', style: TextStyle(fontSize: 34))),
                ),
                const SizedBox(height: 12),
                ShaderMask(
                  shaderCallback: (b) => AppTheme.goldGradient.createShader(b),
                  child: const Text(
                    'BÉTÉ',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 4),
                  ),
                ),
                const SizedBox(height: 4),
                const Text('Groupe Krou · Centre-Ouest', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistorySection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: AppTheme.cardDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.gold.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.history_edu_rounded, color: AppTheme.gold, size: 18),
                ),
                const SizedBox(width: 10),
                const Text(
                  'Histoire du Peuple Bété',
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Text(
              'Les Bétés sont un peuple de Côte d\'Ivoire, vivant principalement dans le centre-ouest du pays. '
              'Ils appartiennent au groupe culturel Krou. Reconnus pour leur riche culture musicale et leurs traditions '
              'orales, ils ont une histoire profondément ancrée dans l\'agriculture et les arts.',
              style: TextStyle(color: AppTheme.textSecondary, fontSize: 14, height: 1.6),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _statBadge(Icons.people, '1.5M+ locuteurs'),
                const SizedBox(width: 10),
                _statBadge(Icons.location_on_outlined, 'Gagnoa, Daloa'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statBadge(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.surfaceMedium,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppTheme.gold, size: 14),
          const SizedBox(width: 5),
          Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildLessonsSection(BuildContext context) {
    final lessons = [
      _LessonData('Les Fruits', 'Apprendre les noms des fruits en Bété', Icons.energy_savings_leaf_rounded, false),
      _LessonData('Les Salutations', 'Bonjour, merci, au revoir...', Icons.waving_hand_rounded, true),
      _LessonData('La Famille', 'Membres et liens familiaux', Icons.family_restroom_rounded, false),
      _LessonData('Les Animaux', 'Noms des animaux courants', Icons.pets_rounded, false),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Leçons disponibles',
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),
          ...lessons.map((l) => _buildLessonCard(context, l)).toList(),
        ],
      ),
    );
  }

  Widget _buildLessonCard(BuildContext context, _LessonData lesson) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/lesson'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surfaceDark,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: lesson.completed ? AppTheme.successLight.withOpacity(0.3) : AppTheme.gold.withOpacity(0.15),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: lesson.completed
                    ? AppTheme.success.withOpacity(0.2)
                    : AppTheme.gold.withOpacity(0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                lesson.icon,
                color: lesson.completed ? AppTheme.successLight : AppTheme.gold,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lesson.title,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                  const SizedBox(height: 4),
                  Text(lesson.subtitle, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (lesson.completed)
              const Icon(Icons.check_circle_rounded, color: AppTheme.successLight, size: 24)
            else
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppTheme.gold.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.play_arrow_rounded, color: AppTheme.gold, size: 18),
              ),
          ],
        ),
      ),
    );
  }
}

class _LessonData {
  final String title, subtitle;
  final IconData icon;
  final bool completed;
  const _LessonData(this.title, this.subtitle, this.icon, this.completed);
}

class _DiamondPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD4A017).withOpacity(0.05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    const spacing = 40.0;
    for (double x = 0; x < size.width + spacing; x += spacing) {
      for (double y = 0; y < size.height + spacing; y += spacing) {
        final path = Path()
          ..moveTo(x, y - 12)
          ..lineTo(x + 12, y)
          ..lineTo(x, y + 12)
          ..lineTo(x - 12, y)
          ..close();
        canvas.drawPath(path, paint);
      }
    }
  }
  @override
  bool shouldRepaint(_) => false;
}

import 'package:flutter/material.dart';
import 'package:my_first_app/theme/app_theme.dart';
import 'package:my_first_app/screens/chat_screen.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  static const _spaces = [
    _SpaceData('Salon Débutants (Bété)', '50 en ligne',  Icons.chat_bubble_rounded,  AppTheme.cardBlue),
    _SpaceData('Discussions Générales',  '120 en ligne', Icons.forum_rounded,         AppTheme.cardGreen),
    _SpaceData('Aide & Corrigés',        '15 en ligne',  Icons.help_rounded,          AppTheme.cardPurple),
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
              _buildQuotaBanner(),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildBotCard(context),
                      const SizedBox(height: 24),
                      const Text('Espaces de discussion', style: TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 14),
                      ..._spaces.map((s) => _buildSpaceCard(s)).toList(),
                      const SizedBox(height: 16),
                      _buildLeaderboard(),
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
          const Text('Messagerie & Bot IA', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w800, fontSize: 17)),
        ],
      ),
    );
  }

  Widget _buildQuotaBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.surfaceLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.gold.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline_rounded, color: AppTheme.gold, size: 18),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Messages restants aujourd\'hui : 5 / 5',
              style: TextStyle(color: AppTheme.textSecondary, fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppTheme.gold.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text('+ Jetons', style: TextStyle(color: AppTheme.gold, fontSize: 11, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  Widget _buildBotCard(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ChatScreen()),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1B5E20), Color(0xFF0D1F0C)],
          ),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppTheme.successLight.withOpacity(0.3), width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppTheme.successLight.withOpacity(0.15),
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.successLight.withOpacity(0.5), width: 2),
              ),
              child: const Center(child: Text('🤖', style: TextStyle(fontSize: 28))),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Bot IA N\'Zassa', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                  SizedBox(height: 4),
                  Text('Traduction, correction, conversations en Bété…', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12, height: 1.3)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppTheme.successLight.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.successLight.withOpacity(0.4)),
              ),
              child: const Text('OUVRIR', style: TextStyle(color: AppTheme.successLight, fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 0.5)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpaceCard(_SpaceData space) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceLight,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: space.color.withOpacity(0.25)),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: space.color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(space.icon, color: space.color, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(space.title, style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(width: 7, height: 7, decoration: const BoxDecoration(color: AppTheme.successLight, shape: BoxShape.circle)),
                    const SizedBox(width: 5),
                    Text(space.online, style: const TextStyle(color: AppTheme.successLight, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios_rounded, color: AppTheme.textMuted, size: 16),
        ],
      ),
    );
  }

  Widget _buildLeaderboard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text('🏆', style: TextStyle(fontSize: 18)),
              SizedBox(width: 8),
              Text('Classement de la semaine', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w800, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 14),
          _leaderboardRow('1', 'Kouamé A.', '3 450 XP', AppTheme.gold),
          _leaderboardRow('2', 'Fatou K.', '2 980 XP', Colors.grey.shade700),
          _leaderboardRow('3', 'Brice D.', '2 710 XP', const Color(0xFFCD7F32)),
        ],
      ),
    );
  }

  Widget _leaderboardRow(String rank, String name, String xp, Color rankColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(color: rankColor.withOpacity(0.2), shape: BoxShape.circle),
            child: Center(child: Text(rank, style: TextStyle(color: rankColor, fontWeight: FontWeight.w900, fontSize: 13))),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(name, style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w600, fontSize: 14))),
          Text(xp, style: const TextStyle(color: AppTheme.gold, fontWeight: FontWeight.w700, fontSize: 13)),
        ],
      ),
    );
  }
}

class _SpaceData {
  final String title, online;
  final IconData icon;
  final Color color;
  const _SpaceData(this.title, this.online, this.icon, this.color);
}
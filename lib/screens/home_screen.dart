import 'package:flutter/material.dart';
import 'package:my_first_app/theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  int _currentNavIndex = 0;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(parent: _fadeController, curve: Curves.easeIn);
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightBg,
      body: Stack(
        children: [
          // Fond dégradé clair
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(gradient: AppTheme.bgGradient),
            ),
          ),
          // Motif africain discret
          Positioned.fill(
            child: CustomPaint(
              painter: _AfricanPatternPainter(),
            ),
          ),
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                children: [
                  _buildTopBar(),
                  Expanded(
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          children: [
                            _buildHeroSection(),
                            const SizedBox(height: 20),
                            _buildMainCategories(context),
                            const SizedBox(height: 20),
                            _buildProgressCard(),
                            const SizedBox(height: 16),
                            _buildEvolutionMap(),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildCircleButton(Icons.menu),
          Row(
            children: [
              // Compteur de jetons
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceLight,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppTheme.gold, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.gold.withOpacity(0.2),
                      blurRadius: 12,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 26,
                      height: 26,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [Color(0xFFFFD700), Color(0xFFC8860A)],
                        ),
                      ),
                      child: const Icon(Icons.monetization_on, color: Color(0xFF8B5E00), size: 18),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '1200',
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        color: AppTheme.success,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.add, color: Colors.white, size: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              _buildCircleButton(Icons.notifications_none, badge: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCircleButton(IconData icon, {bool badge = false}) {
    return Stack(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppTheme.surfaceLight,
            shape: BoxShape.circle,
            border: Border.all(color: AppTheme.gold.withOpacity(0.3)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icon, color: AppTheme.textPrimary, size: 22),
        ),
        if (badge)
          Positioned(
            right: 2,
            top: 2,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: AppTheme.danger,
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.surfaceLight, width: 1.5),
              ),
              child: const Center(
                child: Text('1', style: TextStyle(color: Colors.white, fontSize: 7, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildHeroSection() {
    return SizedBox(
      height: 260,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 220,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppTheme.gold.withOpacity(0.15), AppTheme.surfaceMedium],
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: _buildRailsDecoration(),
          ),
          Positioned(
            right: 20,
            top: 60,
            child: _buildSignpost(),
          ),
          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text(
                  'BONJOUR',
                  style: TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 4,
                    shadows: [Shadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, 2))],
                  ),
                ),
                ShaderMask(
                  shaderCallback: (bounds) => AppTheme.goldGradient.createShader(bounds),
                  child: Text(
                    'MONSIEUR',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 38,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Prêt à apprendre\net à t\'amuser ?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            left: 12,
            child: _buildCharacterPlaceholder(),
          ),
        ],
      ),
    );
  }

  Widget _buildRailsDecoration() {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: CustomPaint(painter: _RailsPainter()),
    );
  }

  Widget _buildSignpost() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSignBoard('APPRENDS'),
        const SizedBox(height: 6),
        _buildSignBoard('EXPLORE'),
        const SizedBox(height: 6),
        _buildSignBoard('GRANDIS'),
      ],
    );
  }

  Widget _buildSignBoard(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: AppTheme.surfaceMedium,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppTheme.gold.withOpacity(0.4), width: 1.5),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(2, 2)),
        ],
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF6B4E2E),
          fontWeight: FontWeight.w900,
          fontSize: 12,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildCharacterPlaceholder() {
    return Container(
      width: 110,
      height: 160,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppTheme.successLight, AppTheme.success],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.gold.withOpacity(0.5), width: 2),
        boxShadow: [
          BoxShadow(
            color: AppTheme.success.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.person, color: Colors.white, size: 60),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              '👍',
              style: TextStyle(fontSize: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainCategories(BuildContext context) {
    final categories = [
      _CategoryData('COURS', 'Apprends pas\nà pas', const Color(0xFF1565C0), Icons.menu_book_rounded, '/lesson'),
      _CategoryData('HISTOIRES', 'Découvre des\nhistoires', const Color(0xFFBF360C), Icons.history_edu_rounded, '/stories'),
      _CategoryData('CHAT BOT', 'Parle et\nprogresse', const Color(0xFF2E7D32), Icons.smart_toy_rounded, '/messages'),
      _CategoryData('PROFIL', 'Vois ton\névolution', const Color(0xFF6A1B9A), Icons.person_rounded, '/profile'),
      _CategoryData('JEUX', 'Apprends en\nt\'amusant', const Color(0xFFC62828), Icons.videogame_asset_rounded, '/games'),
    ];

    return SizedBox(
      height: 190,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return _buildCategoryCard(context, categories[index]);
        },
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, _CategoryData data) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, data.route),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 115,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              data.color,
              data.color.withOpacity(0.7),
            ],
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: data.color.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -15,
              right: -15,
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(22),
                    bottomRight: Radius.circular(22),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              width: 65,
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(22),
                    bottomRight: Radius.circular(22),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(data.icon, color: Colors.white, size: 34),
                  ),
                  const Spacer(),
                  Text(
                    data.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 13,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    data.subtitle,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.surfaceLight,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppTheme.gold.withOpacity(0.3), width: 1.5),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, spreadRadius: 2)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppTheme.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.school, color: AppTheme.success, size: 18),
              ),
              const SizedBox(width: 10),
              Text(
                'TON PROGRÈS D\'APPRENTISSAGE',
                style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w800, fontSize: 11, letterSpacing: 1),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [AppTheme.gold.withOpacity(0.2), AppTheme.gold.withOpacity(0.1)]),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.gold.withOpacity(0.5)),
                ),
                child: Icon(Icons.shield, color: AppTheme.gold, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'NIVEAU 4',
                              style: TextStyle(color: AppTheme.success, fontWeight: FontWeight.w900, fontSize: 14, letterSpacing: 1),
                            ),
                            Text('Intermédiaire', style: TextStyle(color: AppTheme.textSecondary, fontSize: 11)),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('Prochaine récompense', style: TextStyle(color: AppTheme.textMuted, fontSize: 9)),
                            Text('dans 350 XP', style: TextStyle(color: AppTheme.gold, fontSize: 11, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Stack(
                      children: [
                        Container(
                          height: 14,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                        FractionallySizedBox(
                          widthFactor: 0.65,
                          child: Container(
                            height: 14,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [AppTheme.success, AppTheme.successLight]),
                              borderRadius: BorderRadius.circular(7),
                              boxShadow: [BoxShadow(color: AppTheme.success.withOpacity(0.3), blurRadius: 6)],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text('650 / 1000 XP', style: TextStyle(color: AppTheme.textPrimary, fontSize: 11, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: AppTheme.goldGradient,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppTheme.gold),
                  boxShadow: [BoxShadow(color: AppTheme.gold.withOpacity(0.3), blurRadius: 10)],
                ),
                child: Icon(Icons.inventory_2, color: AppTheme.textPrimary, size: 32),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEvolutionMap() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.success.withOpacity(0.08), AppTheme.surfaceMedium],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppTheme.gold.withOpacity(0.3), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ShaderMask(
                shaderCallback: (bounds) => AppTheme.goldGradient.createShader(bounds),
                child: Text(
                  'TA CARTE D\'ÉVOLUTION',
                  style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 1.5),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 120,
            child: Stack(
              children: [
                Positioned(
                  top: 28,
                  left: 20,
                  right: 20,
                  child: CustomPaint(
                    painter: _DottedLinePainter(),
                    size: const Size(double.infinity, 4),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildMapNode('SALUTATIONS', completed: true),
                    _buildMapNode('PRÉSENTATION', completed: true),
                    _buildMapNode('FAMILLE', active: true),
                    _buildMapNode('NOURRITURE', locked: true),
                    _buildMapNode('VOYAGES', locked: true),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapNode(String label, {bool completed = false, bool active = false, bool locked = false}) {
    Color nodeColor;
    Color borderColor;
    Widget icon;

    if (completed) {
      nodeColor = AppTheme.success;
      borderColor = AppTheme.successLight;
      icon = const Icon(Icons.check_circle, color: Colors.white, size: 28);
    } else if (active) {
      nodeColor = AppTheme.gold;
      borderColor = AppTheme.goldLight;
      icon = const Icon(Icons.people, color: AppTheme.textPrimary, size: 28);
    } else {
      nodeColor = Colors.grey.shade300;
      borderColor = Colors.grey.shade400;
      icon = const Icon(Icons.lock, color: Colors.grey, size: 24);
    }

    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: nodeColor,
            shape: BoxShape.circle,
            border: Border.all(color: borderColor, width: active ? 3 : 2),
            boxShadow: active || completed
                ? [BoxShadow(color: borderColor.withOpacity(0.4), blurRadius: 12, spreadRadius: 2)]
                : null,
          ),
          child: Center(child: icon),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: locked ? AppTheme.textMuted : AppTheme.textPrimary,
            fontSize: 8,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            return Icon(
              Icons.star,
              size: 10,
              color: completed
                  ? AppTheme.gold
                  : active && i == 0
                  ? AppTheme.gold
                  : Colors.grey.shade300,
            );
          }),
        ),
      ],
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    final items = [
      _NavItem(Icons.home_rounded, 'ACCUEIL', '/home'),
      _NavItem(Icons.menu_book_rounded, 'COURS', '/lesson'),
      _NavItem(Icons.history_edu_rounded, 'HISTOIRES', '/stories'),
      _NavItem(Icons.smart_toy_rounded, 'CHAT BOT', '/messages'),
      _NavItem(Icons.videogame_asset_rounded, 'JEUX', '/games'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceLight,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
        border: Border(
          top: BorderSide(color: AppTheme.gold.withOpacity(0.3), width: 1),
        ),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, -5))],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isSelected = _currentNavIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() => _currentNavIndex = index);
                  if (index != 0) Navigator.pushNamed(context, item.route);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: isSelected
                      ? BoxDecoration(
                    gradient: AppTheme.goldGradient,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppTheme.gold, width: 1.5),
                    boxShadow: [BoxShadow(color: AppTheme.gold.withOpacity(0.3), blurRadius: 10)],
                  )
                      : null,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.icon,
                        color: isSelected ? AppTheme.textPrimary : AppTheme.textMuted,
                        size: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.label,
                        style: TextStyle(
                          color: isSelected ? AppTheme.textPrimary : AppTheme.textMuted,
                          fontSize: 8,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// ===================== DATA CLASSES =====================

class _CategoryData {
  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;
  final String route;

  const _CategoryData(this.title, this.subtitle, this.color, this.icon, this.route);
}

class _NavItem {
  final IconData icon;
  final String label;
  final String route;

  const _NavItem(this.icon, this.label, this.route);
}

// ===================== CUSTOM PAINTERS =====================

class _AfricanPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.gold.withOpacity(0.08)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    const spacing = 60.0;
    for (double x = 0; x < size.width + spacing; x += spacing) {
      for (double y = 0; y < size.height + spacing; y += spacing) {
        final path = Path()
          ..moveTo(x, y - 15)
          ..lineTo(x + 15, y)
          ..lineTo(x, y + 15)
          ..lineTo(x - 15, y)
          ..close();
        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RailsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.gold.withOpacity(0.3)
      ..strokeWidth = 2;

    final dashPaint = Paint()
      ..color = AppTheme.gold.withOpacity(0.15)
      ..strokeWidth = 1;

    canvas.drawLine(Offset(size.width * 0.4, 0), Offset(0, size.height), paint);
    canvas.drawLine(Offset(size.width * 0.6, 0), Offset(size.width, size.height), paint);

    for (int i = 0; i < 5; i++) {
      final t = i / 4.0;
      final y = size.height * t;
      final leftX = size.width * 0.4 - t * size.width * 0.4;
      final rightX = size.width * 0.6 + t * size.width * 0.4;
      canvas.drawLine(Offset(leftX, y), Offset(rightX, y), dashPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.gold.withOpacity(0.4)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    const dashWidth = 8.0;
    const dashSpace = 8.0;
    double startX = 0;

    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, size.height / 2),
        Offset(startX + dashWidth, size.height / 2),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
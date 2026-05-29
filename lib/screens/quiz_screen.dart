import 'package:flutter/material.dart';
import 'package:my_first_app/theme/app_theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with SingleTickerProviderStateMixin {
  int _score = 0;
  bool _isAnswered = false;
  String? _selectedAnswer;
  late AnimationController _feedbackController;
  late Animation<double> _feedbackAnim;

  final String _correctAnswer = 'Boh';
  final List<String> _options = ['Soko', 'Plê', 'Boh', 'Zia'];

  @override
  void initState() {
    super.initState();
    _feedbackController = AnimationController(duration: const Duration(milliseconds: 500), vsync: this);
    _feedbackAnim = CurvedAnimation(parent: _feedbackController, curve: Curves.elasticOut);
  }

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _checkAnswer(String answer) {
    if (_isAnswered) return;
    setState(() {
      _selectedAnswer = answer;
      _isAnswered = true;
      if (answer == _correctAnswer) _score += 10;
    });
    _feedbackController.forward();
    Future.delayed(const Duration(milliseconds: 1800), _showResultDialog);
  }

  void _showResultDialog() {
    final isCorrect = _selectedAnswer == _correctAnswer;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => Dialog(
        backgroundColor: AppTheme.surfaceLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(color: AppTheme.gold.withOpacity(0.3)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(isCorrect ? '🎉' : '😢', style: const TextStyle(fontSize: 56)),
              const SizedBox(height: 12),
              Text(
                isCorrect ? 'Bravo !' : 'Presque !',
                style: TextStyle(
                  color: isCorrect ? AppTheme.gold : AppTheme.primaryColor,
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              const Text('Leçon terminée !', style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceMedium,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _scoreItem('$_score XP', 'Score', AppTheme.gold),
                    Container(width: 1, height: 36, color: Colors.black12),
                    _scoreItem('+10 🪙', 'Jetons', AppTheme.successLight),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: AppTheme.goldGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    Navigator.pushReplacementNamed(context, '/home');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    foregroundColor: const Color(0xFF3D1F00),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text('RETOUR À L\'ACCUEIL', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14, letterSpacing: 0.5)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _scoreItem(String value, String label, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.w900)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.bgGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Question 1 / 1',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppTheme.textSecondary, fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: AppTheme.cardDecoration(),
                        child: const Text(
                          'Quel est le mot Bété pour "Banane" ?',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.textPrimary, height: 1.3),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Center(
                        child: ScaleTransition(
                          scale: _isAnswered ? _feedbackAnim : const AlwaysStoppedAnimation(1.0),
                          child: Container(
                            width: 90,
                            height: 90,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppTheme.surfaceLight,
                              border: Border.all(color: AppTheme.gold.withOpacity(0.3), width: 2),
                            ),
                            child: const Center(child: Text('🍌', style: TextStyle(fontSize: 46))),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      ..._options.map((o) => _buildOption(o)).toList(),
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
                color: AppTheme.surfaceLight,
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.gold.withOpacity(0.3)),
              ),
              child: const Icon(Icons.close, color: AppTheme.textPrimary, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          const Text('Quiz · Les Fruits', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w800, fontSize: 16)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.gold.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.gold.withOpacity(0.3)),
            ),
            child: const Row(
              children: [
                Icon(Icons.star_rounded, color: AppTheme.gold, size: 16),
                SizedBox(width: 4),
                Text('0 XP', style: TextStyle(color: AppTheme.gold, fontWeight: FontWeight.bold, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ✅ OPTION CORRIGÉE : texte noir sur fond clair
  Widget _buildOption(String option) {
    Color borderColor = AppTheme.gold.withOpacity(0.3);
    Color bgColor     = AppTheme.surfaceLight;  // Fond blanc
    Color textColor   = Colors.black;           // Texte noir
    Widget? trailingIcon;

    if (_isAnswered) {
      if (option == _correctAnswer) {
        borderColor = AppTheme.successLight;
        bgColor     = AppTheme.success.withOpacity(0.15);
        textColor   = AppTheme.success;
        trailingIcon = const Icon(Icons.check_circle_rounded, color: AppTheme.successLight, size: 22);
      } else if (option == _selectedAnswer) {
        borderColor = AppTheme.danger;
        bgColor     = AppTheme.danger.withOpacity(0.1);
        textColor   = AppTheme.danger;
        trailingIcon = const Icon(Icons.cancel_rounded, color: AppTheme.danger, size: 22);
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: () => _checkAnswer(option),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: 1.5),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  option,
                  style: TextStyle(color: textColor, fontWeight: FontWeight.w700, fontSize: 16),
                ),
              ),
              if (trailingIcon != null) trailingIcon,
            ],
          ),
        ),
      ),
    );
  }
}
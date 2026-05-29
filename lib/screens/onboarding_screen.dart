import 'package:flutter/material.dart';
import 'package:my_first_app/theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomController      = TextEditingController();
  final _prenomController   = TextEditingController();

  String? _selectedSexe;
  String? _selectedLangue;
  String? _selectedObjectif;

  final List<String> _sexes     = ['Homme', 'Femme', 'Autre'];
  final List<String> _langues   = ['Français', 'Anglais', 'Dioula', 'Baoulé', 'Bété', 'Autre'];
  final List<String> _objectifs = [
    'Communiquer avec ma famille',
    'Découvrir ma culture',
    'Apprendre pour le travail',
    'Simple curiosité',
  ];

  int _step = 0;
  double get _progress => (_step + 1) / 2;

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    super.dispose();
  }

  void _next() {
    if (_step == 0) {
      if (_formKey.currentState!.validate()) {
        setState(() => _step = 1);
      }
    } else {
      if (_selectedLangue == null || _selectedObjectif == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Veuillez compléter tous les champs'),
            backgroundColor: AppTheme.danger,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
        return;
      }
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.bgGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Form(
                    key: _formKey,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: _step == 0 ? _buildStep0() : _buildStep1(),
                    ),
                  ),
                ),
              ),
              _buildBottomButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: _progress,
              minHeight: 6,
              backgroundColor: AppTheme.surfaceDark,
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.gold),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Étape ${_step + 1} sur 2',
            style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
          ),
          const SizedBox(height: 20),
          ShaderMask(
            shaderCallback: (b) => AppTheme.goldGradient.createShader(b),
            child: const Text(
              'Faisons\nconnaissance !',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                height: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Ces informations nous aident à personnaliser votre apprentissage.',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 14, height: 1.4),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildStep0() {
    return Column(
      key: const ValueKey('step0'),
      children: [
        _field(_nomController, 'Nom', Icons.person_outline),
        const SizedBox(height: 16),
        _field(_prenomController, 'Prénom', Icons.badge_outlined),
        const SizedBox(height: 16),
        _dropdown(
          label: 'Sexe',
          icon: Icons.wc_outlined,
          value: _selectedSexe,
          items: _sexes,
          onChanged: (v) => setState(() => _selectedSexe = v),
          required: false,
        ),
        const SizedBox(height: 32),
      ],
    );
  }

  Widget _buildStep1() {
    return Column(
      key: const ValueKey('step1'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quelle langue voulez-vous apprendre ?',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700, fontSize: 15),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _langues.map((l) => _chip(l, _selectedLangue, (v) => setState(() => _selectedLangue = v))).toList(),
        ),
        const SizedBox(height: 28),
        const Text(
          'Quel est votre objectif principal ?',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700, fontSize: 15),
        ),
        const SizedBox(height: 12),
        ..._objectifs.map((o) => _objectifTile(o)).toList(),
        const SizedBox(height: 32),
      ],
    );
  }

  // ✅ CHIP CORRIGÉ : texte noir quand non sélectionné
  Widget _chip(String label, String? selected, Function(String) onTap) {
    final isSelected = selected == label;
    return GestureDetector(
      onTap: () => onTap(label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.gold : AppTheme.surfaceLight,  // fond blanc clair
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppTheme.gold : AppTheme.gold.withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? const Color(0xFF3D1F00) : Colors.black, // NOIR pour non sélectionné
            fontWeight: FontWeight.w700,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _objectifTile(String label) {
    final isSelected = _selectedObjectif == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedObjectif = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.gold.withOpacity(0.15) : AppTheme.surfaceLight,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppTheme.gold : AppTheme.gold.withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
              color: isSelected ? AppTheme.gold : AppTheme.textSecondary,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: isSelected ? AppTheme.textPrimary : AppTheme.textSecondary,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(TextEditingController ctrl, String label, IconData icon) {
    return TextFormField(
      controller: ctrl,
      style: const TextStyle(color: Colors.black),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppTheme.textMuted, size: 20),
      ),
      validator: (v) => (v == null || v.isEmpty) ? 'Ce champ est requis' : null,
    );
  }

  Widget _dropdown({
    required String label,
    required IconData icon,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
    bool required = true,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      dropdownColor: AppTheme.surfaceLight,
      style: const TextStyle(color: Colors.black),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppTheme.textMuted, size: 20),
      ),
      items: items.map((i) => DropdownMenuItem(value: i, child: Text(i))).toList(),
      onChanged: onChanged,
      validator: required ? (v) => v == null ? 'Champ requis' : null : null,
    );
  }

  Widget _buildBottomButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      child: Row(
        children: [
          if (_step > 0) ...[
            OutlinedButton(
              onPressed: () => setState(() => _step = 0),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.gold,
                side: BorderSide(color: AppTheme.gold.withOpacity(0.5)),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Icon(Icons.arrow_back),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                gradient: AppTheme.goldGradient,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [BoxShadow(color: AppTheme.gold.withOpacity(0.35), blurRadius: 16, offset: const Offset(0, 4))],
              ),
              child: ElevatedButton(
                onPressed: _next,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  foregroundColor: const Color(0xFF3D1F00),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: Text(
                  _step == 0 ? 'CONTINUER' : 'CRÉER MON PROFIL',
                  style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15, letterSpacing: 1),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
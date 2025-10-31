import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: AppTheme.gradientBackground,
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // タイトル
                const Text(
                  'ハリーポッター\n絵合わせゲーム',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 60),

                // ゲーム開始ボタン
                _MenuButton(
                  label: '絵合わせスタート',
                  icon: Icons.grid_on,
                  onPressed: () => context.push('/game'),
                ),
                const SizedBox(height: 20),

                // 履歴ボタン
                _MenuButton(
                  label: '履歴',
                  icon: Icons.history,
                  onPressed: () => context.push('/history'),
                ),
                const SizedBox(height: 20),

                // おまけボタン
                _MenuButton(
                  label: 'おまけ（呪文一覧）',
                  icon: Icons.auto_awesome,
                  onPressed: () => context.push('/spells'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const _MenuButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 28),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.cyan.shade700,
          padding: const EdgeInsets.symmetric(vertical: 20),
        ),
      ),
    );
  }
}

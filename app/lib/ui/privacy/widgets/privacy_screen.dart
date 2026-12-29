// Copyright 2026 Christian Delicaat. All rights reserved.

import 'package:app/themes/glass_theme.dart';
import 'package:app/ui/shared/app_state.dart';
import 'package:app/ui/shared/glass/glass_card.dart';
import 'package:app/ui/shared/glass/glass_scaffold.dart';
import 'package:flutter/material.dart';

/// The privacy policy, opened from the About group in the settings.
// TODO: replace the placeholder text with the actual privacy policy.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  static const _sections = [
    (
      'Lorem ipsum',
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et '
          'dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip '
          'ex ea commodo consequat.',
    ),
    (
      'Dolor sit amet',
      'Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. '
          'Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est '
          'laborum.',
    ),
    (
      'Consectetur adipiscing',
      'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem '
          'aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt '
          'explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit.',
    ),
    (
      'Tempor incididunt',
      'Neque porro quisquam est, qui dolorem ipsum quia dolor sit amet, consectetur, adipisci velit, sed quia non '
          'numquam eius modi tempora incidunt ut labore et dolore magnam aliquam quaerat voluptatem.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return GlassScaffold(
      game: selectedGame.value,
      title: 'Privacy policy',
      showGameSwitcher: false,
      children: [
        GlassCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (i, (heading, body)) in _sections.indexed) ...[
                if (i > 0) const SizedBox(height: 20),
                Text(
                  heading,
                  style: TextStyle(color: glass.textPrimary, fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Text(body, style: TextStyle(color: glass.textSecondary, fontSize: 14, height: 1.5)),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

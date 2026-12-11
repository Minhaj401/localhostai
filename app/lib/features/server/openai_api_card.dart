import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../services/node_client.dart';
import '../../theme/tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/command_pill.dart';

class OpenAiApiCard extends StatelessWidget {
  const OpenAiApiCard({super.key, required this.endpoint, required this.info});

  final String endpoint;
  final NodeInfo? info;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final authHint = switch (info?.pairing) {
      true =>
        'Use the pairing token from ~/.localhostai/pair_token on the laptop as your API key.',
      false =>
        'No API key is required. If your SDK asks for one, use a placeholder such as local.',
      null =>
        'If pairing is enabled, use the laptop’s pairing token as your API key.',
    };

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(LucideIcons.terminal, color: C.accent, size: 20),
            const SizedBox(width: S.x2),
            Expanded(
              child: Semantics(
                header: true,
                child: Text('OpenAI-compatible API', style: text.titleLarge),
              ),
            ),
          ]),
          const SizedBox(height: S.x2),
          Text(
            'Use the OpenAI SDK with your local model for hackathon demos, scripts, and apps. Chat Completions supports streaming.',
            style: text.bodyMedium,
          ),
          const SizedBox(height: S.x3),
          if (endpoint.isEmpty)
            Text(
              'Pair a laptop to see its network address. On the laptop itself, the default is http://127.0.0.1:8765/v1.',
              style: text.bodyMedium,
            )
          else ...[
            Text('API base URL', style: text.titleSmall),
            const SizedBox(height: S.x1),
            CommandPill(command: '$endpoint/v1', label: 'Copy API base URL'),
            const SizedBox(height: S.x3),
            Text(authHint, style: text.bodyMedium),
          ],
          const SizedBox(height: S.x2),
          Text(
            'Load a model on the laptop and use /v1/models to find its ID. For web apps, send requests from your backend.',
            style: text.bodyMedium,
          ),
        ],
      ),
    );
  }
}

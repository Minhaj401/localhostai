import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../models/model_download_info.dart';
import '../../theme/theme.dart';
import '../../theme/tokens.dart';

class ModelDownloadDetails extends StatelessWidget {
  const ModelDownloadDetails(this.info, {super.key});

  static const _native = MethodChannel('localhostai/native');
  final ModelDownloadInfo info;

  Future<void> _open(BuildContext context, Uri uri) async {
    try {
      if (await _native
              .invokeMethod<bool>('openModelLink', {'url': uri.toString()}) ==
          true) {
        return;
      }
    } on PlatformException {
      // The browser may be unavailable on this device.
    } on MissingPluginException {
      // The Android channel is unavailable on this platform.
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Could not open the model page in your browser.')));
  }

  Widget _link(BuildContext context, String title, Uri uri) => TextButton.icon(
        label: Text(title),
        icon: const Icon(LucideIcons.externalLink, size: 16),
        onPressed: () => _open(context, uri),
      );

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
              info.source.isEmpty ? 'Source unknown' : 'Source: ${info.source}',
              style: mono(12)),
          const SizedBox(height: S.x1),
          Text(info.licenseLabel, style: mono(12)),
          if (info.note.isNotEmpty) ...[
            const SizedBox(height: S.x2),
            Text(info.note,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: C.warn)),
          ],
          if (info.sourceUri != null || info.licenseUri != null)
            Wrap(
              spacing: S.x2,
              children: [
                if (info.sourceUri case final uri?)
                  _link(context, 'View source', uri),
                if (info.licenseUri case final uri?)
                  _link(context, 'Read license', uri),
              ],
            ),
        ],
      );
}

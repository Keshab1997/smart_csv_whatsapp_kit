import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'csv_whatsapp_strings.dart';
import 'whatsapp_templates.dart';

class CsvExportActionTile extends StatelessWidget {
  final CsvWhatsAppStrings strings;
  final VoidCallback onExportPressed;

  const CsvExportActionTile({
    super.key,
    this.strings = const CsvWhatsAppStrings(),
    required this.onExportPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.table_view_outlined),
      title: Text(strings.exportCsvTitle),
      subtitle: Text(strings.exportCsvSubtitle),
      trailing: const Icon(Icons.download_rounded),
      onTap: onExportPressed,
    );
  }
}

class WhatsAppReminderCard extends StatelessWidget {
  final String message;
  final String? phone;
  final CsvWhatsAppStrings strings;
  final ValueChanged<String>? onOpenWhatsAppUrl;

  const WhatsAppReminderCard({
    super.key,
    required this.message,
    this.phone,
    this.strings = const CsvWhatsAppStrings(),
    this.onOpenWhatsAppUrl,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final waUrl = WhatsAppTemplateBuilder.buildWhatsAppUrl(
      phone: phone,
      message: message,
    );

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              strings.previewSheetTitle,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: SelectableText(message),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              alignment: WrapAlignment.end,
              children: [
                OutlinedButton.icon(
                  icon: const Icon(Icons.copy_rounded, size: 16),
                  label: Text(strings.copyMessageButton),
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: message));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(strings.messageCopiedToast)),
                      );
                    }
                  },
                ),
                if (onOpenWhatsAppUrl != null)
                  FilledButton.icon(
                    icon: const Icon(Icons.send_rounded, size: 16),
                    label: Text(strings.sendWhatsAppButton),
                    onPressed: () => onOpenWhatsAppUrl!(waUrl),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

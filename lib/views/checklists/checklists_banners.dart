import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry/theme/app_theme.dart';

class ChecklistsErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ChecklistsErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(onPressed: onRetry, child: Text(m.common.retry)),
          ],
        ),
      ),
    );
  }
}

class ChecklistsTrashBanner extends StatelessWidget {
  final VoidCallback onExit;

  const ChecklistsTrashBanner({super.key, required this.onExit});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      color: AppSurfaces.of(context).raised,
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 8, 8),
      child: Row(
        children: [
          Icon(Icons.delete_outline, size: 18, color: cs.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              m.checklists.trashTitle,
              style: TextStyle(color: cs.onSurfaceVariant),
            ),
          ),
          TextButton.icon(
            onPressed: onExit,
            icon: const Icon(Icons.close, size: 16),
            label: Text(m.checklists.exitTrash),
          ),
        ],
      ),
    );
  }
}

class ChecklistsArchiveBanner extends StatelessWidget {
  final VoidCallback onExit;

  const ChecklistsArchiveBanner({super.key, required this.onExit});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      color: AppSurfaces.of(context).raised,
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 8, 8),
      child: Row(
        children: [
          Icon(Icons.archive_outlined, size: 18, color: cs.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              m.checklists.archiveTitle,
              style: TextStyle(color: cs.onSurfaceVariant),
            ),
          ),
          TextButton.icon(
            onPressed: onExit,
            icon: const Icon(Icons.close, size: 16),
            label: Text(m.checklists.exitArchive),
          ),
        ],
      ),
    );
  }
}

/// Above an inventory with items needing restock but nowhere to put them.
/// [onClose] hides it for good on this inventory.
class NoRestockChecklistNotice extends StatelessWidget {
  const NoRestockChecklistNotice({super.key, this.onClose});

  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      color: AppSurfaces.of(context).raised,
      padding: EdgeInsetsDirectional.fromSTEB(
        16,
        10,
        onClose == null ? 16 : 4,
        10,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, size: 18, color: cs.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              m.stock.noRestockChecklist,
              style: TextStyle(color: cs.onSurfaceVariant),
            ),
          ),
          if (onClose != null)
            IconButton(
              icon: const Icon(Icons.close, size: 18),
              tooltip: m.common.dismiss,
              visualDensity: VisualDensity.compact,
              color: cs.onSurfaceVariant,
              onPressed: onClose,
            ),
        ],
      ),
    );
  }
}

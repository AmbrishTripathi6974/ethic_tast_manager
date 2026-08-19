import 'package:flutter/material.dart';
import 'package:task_manager/features/tasks/data/sync/app_sync_status.dart';

class SyncIndicator extends StatelessWidget {
  const SyncIndicator({
    super.key,
    required this.status,
    required this.isOnline,
    this.onRetry,
  });

  final AppSyncStatus status;
  final bool isOnline;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final resolved = isOnline ? status : AppSyncStatus.offline;
    final (icon, label) = switch (resolved) {
      AppSyncStatus.offline => (Icons.cloud_off_rounded, 'Offline'),
      AppSyncStatus.syncing => (Icons.sync_rounded, 'Syncing...'),
      AppSyncStatus.pending => (Icons.cloud_upload_outlined, 'Pending changes'),
      AppSyncStatus.failed => (Icons.sync_problem_rounded, 'Sync failed'),
      AppSyncStatus.synced ||
      AppSyncStatus.online => (Icons.cloud_done_outlined, 'Synced'),
    };

    final canRetry =
        onRetry != null && isOnline && resolved != AppSyncStatus.syncing;
    final scheme = Theme.of(context).colorScheme;

    return Semantics(
      button: canRetry,
      label: canRetry ? '$label. Double tap to sync now.' : label,
      child: Material(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: canRetry ? onRetry : null,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (resolved == AppSyncStatus.syncing)
                  SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: scheme.primary,
                    ),
                  )
                else
                  Icon(icon, size: 16, color: scheme.primary),
                const SizedBox(width: 6),
                Text(label, style: Theme.of(context).textTheme.labelMedium),
                if (canRetry &&
                    (resolved == AppSyncStatus.failed ||
                        resolved == AppSyncStatus.pending)) ...[
                  const SizedBox(width: 4),
                  Icon(Icons.refresh_rounded, size: 14, color: scheme.primary),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

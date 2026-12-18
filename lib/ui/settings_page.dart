import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/backup/backup_models.dart';
import 'package:roost/data/backup/backup_service.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';

/// 设置页：导出备份与导入备份。
class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

enum _BusyAction { export, import }

class _SettingsPageState extends ConsumerState<SettingsPage> {
  _BusyAction? _busyAction;

  bool get _busy => _busyAction != null;

  @override
  Widget build(BuildContext context) {
    final t = context.t.settingsPage;
    final busyText = switch (_busyAction) {
      _BusyAction.export => t.exporting,
      _BusyAction.import => t.importing,
      null => null,
    };
    return Scaffold(
      appBar: AppBar(title: Text(t.title)),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          ListTile(
            leading: const Icon(Icons.upload_file_outlined),
            title: Text(t.exportBackup),
            subtitle: Text(t.exportBackupHint),
            enabled: !_busy,
            onTap: _busy ? null : _export,
          ),
          ListTile(
            leading: const Icon(Icons.download_outlined),
            title: Text(t.importBackup),
            subtitle: Text(t.importBackupHint),
            enabled: !_busy,
            onTap: _busy ? null : _import,
          ),
          if (busyText != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Center(child: Text(busyText)),
            ),
        ],
      ),
    );
  }

  Future<void> _export() async {
    if (_busy) {
      return;
    }
    final service = ref.read(backupServiceProvider);
    final writer = ref.read(backupTempFileWriterProvider);
    final sharer = ref.read(backupSharerProvider);
    final messenger = ScaffoldMessenger.of(context);
    final doneMessage = context.t.settingsPage.exportDone;
    final failedMessage = context.t.settingsPage.exportFailed;
    setState(() => _busyAction = _BusyAction.export);
    try {
      final zipBytes = await service.exportZip();
      final path = await writer.writeTempZip(zipBytes);
      await sharer.shareBackupZip(path);
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(doneMessage)));
      }
    } catch (_) {
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(failedMessage)));
      }
    } finally {
      if (mounted) {
        setState(() => _busyAction = null);
      }
    }
  }

  Future<void> _import() async {
    if (_busy) {
      return;
    }
    final picker = ref.read(backupFilePickerProvider);
    final service = ref.read(backupServiceProvider);
    final messenger = ScaffoldMessenger.of(context);
    final t = context.t.settingsPage;
    try {
      final picked = await picker.pickBackupZip();
      if (picked == null || !mounted) {
        return;
      }
      final BackupPackage package;
      try {
        package = service.decodeZip(picked.bytes);
      } on BackupImportException catch (error) {
        if (mounted) {
          await _showImportError(error);
        }
        return;
      }
      if (!mounted) {
        return;
      }
      final mode = await showDialog<BackupImportMode>(
        context: context,
        builder: (dialogContext) => const _ImportModeDialog(),
      );
      if (mode == null || !mounted) {
        return;
      }
      if (mode == BackupImportMode.merge) {
        final preview = await service.previewMerge(package);
        if (!mounted) {
          return;
        }
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (dialogContext) {
            final dialogT = dialogContext.t.settingsPage;
            return AlertDialog(
              title: Text(dialogT.mergeConfirmTitle),
              content: Text(
                dialogT.mergeConfirmMessage(
                  listings: preview.overwrittenListingCount,
                  media: preview.overwrittenMediaCount,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: Text(dialogT.cancel),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                  child: Text(dialogT.mergeConfirm),
                ),
              ],
            );
          },
        );
        if (confirmed != true || !mounted) {
          return;
        }
      }
      if (!mounted) {
        return;
      }
      setState(() => _busyAction = _BusyAction.import);
      try {
        await service.importPackage(package, mode: mode);
        if (mounted) {
          messenger.showSnackBar(SnackBar(content: Text(t.importDone)));
        }
      } catch (_) {
        if (mounted) {
          messenger.showSnackBar(SnackBar(content: Text(t.importFailed)));
        }
      } finally {
        if (mounted) {
          setState(() => _busyAction = null);
        }
      }
    } catch (_) {
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(t.importFailed)));
      }
    }
  }

  Future<void> _showImportError(BackupImportException error) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final t = dialogContext.t.settingsPage;
        return AlertDialog(
          title: Text(t.importFailedTitle),
          content: Text(_importErrorMessage(dialogContext, error)),
          actions: [
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(t.ok),
            ),
          ],
        );
      },
    );
  }

  String _importErrorMessage(
    BuildContext context,
    BackupImportException error,
  ) {
    final t = context.t.settingsPage;
    return switch (error.kind) {
      BackupImportErrorKind.corruptedZip => t.importErrorCorruptedZip,
      BackupImportErrorKind.missingManifest => t.importErrorMissingManifest,
      BackupImportErrorKind.invalidManifest => t.importErrorInvalidManifest,
      BackupImportErrorKind.unsupportedVersion =>
        t.importErrorUnsupportedVersion(
          version: error.foundVersion ?? 0,
          supported: backupFormatVersion,
        ),
      BackupImportErrorKind.invalidEntryName => t.importErrorInvalidEntryName,
      BackupImportErrorKind.invalidData => t.importErrorInvalidData,
      BackupImportErrorKind.missingMedia => t.importErrorMissingMedia,
    };
  }
}

class _ImportModeDialog extends StatelessWidget {
  const _ImportModeDialog();

  @override
  Widget build(BuildContext context) {
    final t = context.t.settingsPage;
    return AlertDialog(
      title: Text(t.importModeTitle),
      content: Text(t.importModeMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(BackupImportMode.merge),
          child: Text(t.importModeMerge),
        ),
        FilledButton(
          onPressed: () =>
              Navigator.of(context).pop(BackupImportMode.replaceAll),
          child: Text(t.importModeReplace),
        ),
      ],
    );
  }
}

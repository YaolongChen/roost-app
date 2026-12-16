import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';

/// 删除房源：先弹二次确认，确认后连它的子记录和媒体文件一起清掉。
///
/// 返回是否真的删了。
Future<bool> confirmAndDeleteListing(
  BuildContext context,
  WidgetRef ref,
  int listingId,
) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(dialogContext.t.listingDelete.title),
      content: Text(dialogContext.t.listingDelete.message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(dialogContext.t.listingDelete.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(dialogContext.t.listingDelete.confirm),
        ),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) {
    return false;
  }

  try {
    final paths = await ref
        .read(listingRepositoryProvider)
        .deleteListing(listingId);
    final mediaFileStore = await ref.read(mediaFileStoreProvider.future);
    await mediaFileStore.deleteFiles(paths);
    return true;
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.t.listingDelete.failed)),
      );
    }
    return false;
  }
}

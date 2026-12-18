import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';

/// 删除房源：先弹二次确认，确认后连它的子记录和媒体文件一起清掉。
Future<void> confirmAndDeleteListing(
  BuildContext context,
  WidgetRef ref,
  int listingId,
) async {
  // 弹窗期间这张卡片可能已经从列表里消失；ref 在控件卸载后不能再用，先把依赖拿到手。
  final repository = ref.read(listingRepositoryProvider);
  final mediaFileStore = ref.read(mediaFileStoreProvider);
  final compareBasket = ref.read(compareBasketProvider.notifier);
  final failedMessage = context.t.listingDelete.failed;
  final filesFailedMessage = context.t.listingDelete.filesFailed;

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
  if (confirmed != true) {
    return;
  }

  final List<String> paths;
  try {
    paths = await repository.deleteListing(listingId);
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(failedMessage)));
    }
    return;
  }
  compareBasket.remove(listingId);

  // 房源和子记录已经删掉；文件清理失败只提示，不再当成整条删除失败。
  try {
    await mediaFileStore.deleteFiles(paths);
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(filesFailedMessage)));
    }
  }
}

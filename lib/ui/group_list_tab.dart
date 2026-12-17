import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';

/// 分组列表：新建、重命名、删除分组。
///
/// 分组名唯一；删除分组只解除房源与它的归属关系，不删除房源。
class GroupListTab extends ConsumerWidget {
  const GroupListTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _createGroup(context, ref),
        icon: const Icon(Icons.add),
        label: Text(context.t.groupList.newGroup),
      ),
      body: ref
          .watch(groupsProvider)
          .when(
            data: (groups) => groups.isEmpty
                ? Center(child: Text(context.t.listingsPage.groupsEmpty))
                : ListView(
                    padding: const EdgeInsets.only(top: 8, bottom: 88),
                    children: [
                      for (final group in groups)
                        _buildGroupTile(context, ref, group),
                    ],
                  ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) =>
                Center(child: Text(context.t.listingsPage.loadFailed)),
          ),
    );
  }

  Widget _buildGroupTile(BuildContext context, WidgetRef ref, Group group) {
    return ListTile(
      title: Text(group.name),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: context.t.groupList.renameTooltip(name: group.name),
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => _renameGroup(context, ref, group),
          ),
          IconButton(
            tooltip: context.t.groupList.deleteTooltip(name: group.name),
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _deleteGroup(context, ref, group),
          ),
        ],
      ),
    );
  }

  Future<void> _createGroup(BuildContext context, WidgetRef ref) async {
    final repository = ref.read(listingRepositoryProvider);
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => _GroupNameDialog(
        title: dialogContext.t.groupList.newGroup,
        confirmLabel: dialogContext.t.groupList.create,
        onSubmit: (name) async {
          await repository.createGroup(name);
        },
      ),
    );
  }

  Future<void> _renameGroup(
    BuildContext context,
    WidgetRef ref,
    Group group,
  ) async {
    final repository = ref.read(listingRepositoryProvider);
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => _GroupNameDialog(
        title: dialogContext.t.groupList.renameGroup,
        confirmLabel: dialogContext.t.groupList.save,
        initialName: group.name,
        onSubmit: (name) async {
          await repository.renameGroup(group.id, name);
        },
      ),
    );
  }

  Future<void> _deleteGroup(
    BuildContext context,
    WidgetRef ref,
    Group group,
  ) async {
    final repository = ref.read(listingRepositoryProvider);
    final failedMessage = context.t.groupList.deleteFailed;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.t.groupList.deleteGroup),
        content: Text(dialogContext.t.groupList.deleteMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(dialogContext.t.groupList.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(dialogContext.t.groupList.delete),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }
    try {
      await repository.deleteGroup(group.id);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(failedMessage)));
      }
    }
  }
}

/// 新建与重命名分组共用的名称输入弹窗；重名或空名称时留在弹窗里提示。
class _GroupNameDialog extends StatefulWidget {
  const _GroupNameDialog({
    required this.title,
    required this.confirmLabel,
    required this.onSubmit,
    this.initialName = '',
  });

  final String title;
  final String confirmLabel;
  final String initialName;
  final Future<void> Function(String name) onSubmit;

  @override
  State<_GroupNameDialog> createState() => _GroupNameDialogState();
}

class _GroupNameDialogState extends State<_GroupNameDialog> {
  late final TextEditingController _controller;
  String? _error;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving) {
      return;
    }
    final name = _controller.text.trim();
    if (name.isEmpty) {
      setState(() => _error = context.t.groupList.nameRequired);
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSubmit(name);
      if (!mounted) {
        return;
      }
      Navigator.of(context).pop();
    } on DuplicateGroupNameException {
      if (!mounted) {
        return;
      }
      setState(() {
        _saving = false;
        _error = context.t.groupList.nameTaken;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _saving = false;
        _error = context.t.groupList.saveFailed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        enabled: !_saving,
        decoration: InputDecoration(
          labelText: context.t.groupList.groupName,
          errorText: _error,
          border: const OutlineInputBorder(),
        ),
        onChanged: (_) {
          if (_error != null) {
            setState(() => _error = null);
          }
        },
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: Text(context.t.groupList.cancel),
        ),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: Text(widget.confirmLabel),
        ),
      ],
    );
  }
}

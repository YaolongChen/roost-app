import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';

/// 新建房源的表单：只有名称必填，其余字段留到以后再补。
class ListingFormPage extends ConsumerStatefulWidget {
  const ListingFormPage({super.key});

  @override
  ConsumerState<ListingFormPage> createState() => _ListingFormPageState();
}

class _ListingFormPageState extends ConsumerState<ListingFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.t.listingForm.newTitle),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: Text(context.t.listingForm.save),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              autofocus: true,
              decoration: InputDecoration(
                labelText: context.t.fields.name,
                border: const OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _save(),
              validator: (value) => (value ?? '').trim().isEmpty
                  ? context.t.listingForm.nameRequired
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (_saving || !(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() => _saving = true);
    try {
      await ref
          .read(listingRepositoryProvider)
          .saveListing(ListingDraft(name: _nameController.text));
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.t.listingForm.saveFailed)),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }
}

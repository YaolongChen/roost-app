import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/listing_fields.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';
import 'package:roost/ui/listing_detail_page.dart';
import 'package:roost/ui/listing_enum_labels.dart';
import 'package:roost/ui/listing_field_labels.dart';
import 'package:roost/ui/listing_value_format.dart';

/// 房源录入表单：单页长表单，五个分区各自折叠，只有名称必填。
///
/// 传入 [initialDraft] 时编辑已有房源；否则新建。
class ListingFormPage extends ConsumerStatefulWidget {
  const ListingFormPage({super.key, this.initialDraft});

  final ListingDraft? initialDraft;

  @override
  ConsumerState<ListingFormPage> createState() => _ListingFormPageState();
}

class _SourceControllers {
  _SourceControllers(ListingSourceDraft source)
    : platform = TextEditingController(text: source.platform ?? ''),
      linkOrNote = TextEditingController(text: source.linkOrNote ?? '');

  final TextEditingController platform;
  final TextEditingController linkOrNote;

  void dispose() {
    platform.dispose();
    linkOrNote.dispose();
  }
}

class _ExtraFeeControllers {
  _ExtraFeeControllers(ExtraFeeDraft fee)
    : name = TextEditingController(text: fee.name),
      amount = TextEditingController(
        text: fee.amount == null ? '' : formatListingNumber(fee.amount!),
      );

  final TextEditingController name;
  final TextEditingController amount;

  void dispose() {
    name.dispose();
    amount.dispose();
  }
}

class _ListingFormPageState extends ConsumerState<ListingFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final ListingDraft _draft;
  final Map<String, TextEditingController> _controllers = {};
  final List<_SourceControllers> _sourceControllers = [];
  final List<_SourceControllers> _retiredSourceControllers = [];
  final List<_ExtraFeeControllers> _extraFeeControllers = [];
  final List<_ExtraFeeControllers> _retiredExtraFeeControllers = [];
  bool _saving = false;

  bool get _isEditing => _draft.id != null;

  @override
  void initState() {
    super.initState();
    _draft = widget.initialDraft ?? ListingDraft(name: '');
    for (final field in listingFields) {
      final controller = _controllerFor(field);
      if (controller != null) {
        _controllers[field.key] = controller;
      }
    }
    for (final source in _draft.sources) {
      _sourceControllers.add(_SourceControllers(source));
    }
    for (final fee in _draft.extraFees) {
      _extraFeeControllers.add(_ExtraFeeControllers(fee));
    }
  }

  TextEditingController? _controllerFor(ListingFieldSpec field) {
    final value = field.read(_draft);
    return switch (field.kind) {
      ListingFieldKind.text => TextEditingController(
        text: value as String? ?? '',
      ),
      ListingFieldKind.integer => TextEditingController(
        text: value == null ? '' : '$value',
      ),
      ListingFieldKind.real => TextEditingController(
        text: value == null ? '' : formatListingNumber(value as double),
      ),
      ListingFieldKind.date => TextEditingController(
        text: value == null ? '' : formatListingDate(value as DateTime),
      ),
      _ => null,
    };
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    for (final source in _sourceControllers) {
      source.dispose();
    }
    for (final source in _retiredSourceControllers) {
      source.dispose();
    }
    for (final fee in _extraFeeControllers) {
      fee.dispose();
    }
    for (final fee in _retiredExtraFeeControllers) {
      fee.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filled = filledListingSectionCount(_draft);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing
              ? context.t.listingForm.editTitle
              : context.t.listingForm.newTitle,
        ),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: Text(context.t.listingForm.save),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(32),
          child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${context.t.listingForm.filledPrefix} $filled/${ListingSection.values.length}',
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final section in ListingSection.values)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _buildSection(context, section),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, ListingSection section) {
    final fields = listingFieldsIn(section);
    final children = <Widget>[];
    var extraFeesAdded = false;
    for (final field in fields) {
      if (section == ListingSection.costs &&
          !extraFeesAdded &&
          field.key == 'agencyFeeType') {
        children.add(_buildExtraFeesEditor(context));
        extraFeesAdded = true;
      }
      children.add(_buildField(field));
    }
    if (section == ListingSection.costs && !extraFeesAdded) {
      children.add(_buildExtraFeesEditor(context));
    }
    if (section == ListingSection.overview) {
      children.add(_buildSourcesEditor(context));
    }
    if (fields.isEmpty && section != ListingSection.overview) {
      children.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(context.t.listingForm.sectionComingSoon),
          ),
        ),
      );
    }
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        key: ValueKey<String>('listing-section-${section.name}'),
        title: Text(listingSectionLabel(section)),
        initiallyExpanded:
            section == ListingSection.overview ||
            section == ListingSection.physical,
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: children,
      ),
    );
  }

  Widget _buildField(ListingFieldSpec field) {
    final label = listingFieldLabel(field.key);
    switch (field.kind) {
      case ListingFieldKind.text:
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: TextFormField(
            controller: _controllers[field.key],
            decoration: InputDecoration(
              labelText: label,
              border: const OutlineInputBorder(),
            ),
            validator: field.required
                ? (value) => (value ?? '').trim().isEmpty
                      ? context.t.listingForm.nameRequired
                      : null
                : null,
            onChanged: (value) => _onTextChanged(field, value),
          ),
        );
      case ListingFieldKind.integer:
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: TextFormField(
            controller: _controllers[field.key],
            keyboardType: const TextInputType.numberWithOptions(signed: true),
            decoration: InputDecoration(
              labelText: label,
              suffixText: listingUnitLabel(field.unitKey),
              border: const OutlineInputBorder(),
            ),
            validator: (value) {
              final text = (value ?? '').trim();
              if (text.isEmpty) {
                return null;
              }
              return int.tryParse(text) == null
                  ? context.t.listingForm.integerInvalid
                  : null;
            },
            onChanged: (value) => _onNumericChanged(field, value),
          ),
        );
      case ListingFieldKind.real:
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: TextFormField(
            controller: _controllers[field.key],
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
              signed: true,
            ),
            decoration: InputDecoration(
              labelText: label,
              suffixText: listingUnitLabel(field.unitKey),
              border: const OutlineInputBorder(),
            ),
            validator: (value) {
              final text = (value ?? '').trim();
              if (text.isEmpty) {
                return null;
              }
              return double.tryParse(text) == null
                  ? context.t.listingForm.numberInvalid
                  : null;
            },
            onChanged: (value) => _onNumericChanged(field, value),
          ),
        );
      case ListingFieldKind.enumeration:
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: DropdownButtonFormField<Object>(
            initialValue: field.read(_draft),
            isExpanded: true,
            decoration: _dropdownDecoration(field, label),
            hint: Text(context.t.common.notFilled),
            items: [
              for (final option in field.enumValues)
                DropdownMenuItem<Object>(
                  value: option,
                  child: Text(keyedEnumLabel(option)),
                ),
            ],
            onChanged: (value) => _updateField(field, value),
          ),
        );
      case ListingFieldKind.boolean:
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: DropdownButtonFormField<Object>(
            initialValue: field.read(_draft),
            decoration: _dropdownDecoration(field, label),
            hint: Text(context.t.common.notFilled),
            items: [
              DropdownMenuItem<Object>(
                value: true,
                child: Text(context.t.common.yes),
              ),
              DropdownMenuItem<Object>(
                value: false,
                child: Text(context.t.common.no),
              ),
            ],
            onChanged: (value) => _updateField(field, value),
          ),
        );
      case ListingFieldKind.date:
        final date = field.read(_draft) as DateTime?;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: TextFormField(
            controller: _controllers[field.key],
            readOnly: true,
            decoration: InputDecoration(
              labelText: label,
              border: const OutlineInputBorder(),
              suffixIcon: date == null
                  ? const Icon(Icons.calendar_today)
                  : IconButton(
                      tooltip: context.t.common.clear,
                      icon: const Icon(Icons.clear),
                      onPressed: () => _clearDate(field),
                    ),
            ),
            onTap: () => _pickDate(field),
          ),
        );
    }
  }

  InputDecoration _dropdownDecoration(ListingFieldSpec field, String label) {
    final canClear = field.clearable && field.read(_draft) != null;
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      suffixIcon: canClear
          ? IconButton(
              tooltip: context.t.common.clear,
              icon: const Icon(Icons.clear),
              onPressed: () => _updateField(field, null),
            )
          : null,
    );
  }

  Widget _buildSourcesEditor(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: Text(
                listingFieldLabel('sources'),
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            TextButton.icon(
              onPressed: _addSource,
              icon: const Icon(Icons.add),
              label: Text(context.t.listingForm.addSource),
            ),
          ],
        ),
        for (var i = 0; i < _draft.sources.length; i++)
          _buildSourceEditor(context, i),
        if (_draft.sources.isEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(context.t.common.notFilled),
            ),
          ),
      ],
    );
  }

  Widget _buildSourceEditor(BuildContext context, int index) {
    final controllers = _sourceControllers[index];
    final source = _draft.sources[index];
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controllers.platform,
                      decoration: InputDecoration(
                        labelText: listingFieldLabel('sourcePlatform'),
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: (value) {
                        final trimmed = value.trim();
                        setState(() {
                          source.platform = trimmed.isEmpty ? null : trimmed;
                        });
                      },
                    ),
                  ),
                  IconButton(
                    tooltip: context.t.listingForm.removeSource,
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _removeSource(index),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: controllers.linkOrNote,
                decoration: InputDecoration(
                  labelText: listingFieldLabel('sourceLinkOrNote'),
                  border: const OutlineInputBorder(),
                ),
                onChanged: (value) {
                  final trimmed = value.trim();
                  setState(() {
                    source.linkOrNote = trimmed.isEmpty ? null : trimmed;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onTextChanged(ListingFieldSpec field, String value) {
    final trimmed = value.trim();
    setState(() {
      field.write(_draft, trimmed.isEmpty ? null : trimmed);
    });
  }

  void _onNumericChanged(ListingFieldSpec field, String value) {
    final trimmed = value.trim();
    final Object? parsed;
    if (trimmed.isEmpty) {
      parsed = null;
    } else if (field.kind == ListingFieldKind.integer) {
      parsed = int.tryParse(trimmed);
    } else {
      parsed = double.tryParse(trimmed);
    }
    setState(() {
      field.write(_draft, parsed);
    });
  }

  void _updateField(ListingFieldSpec field, Object? value) {
    setState(() {
      field.write(_draft, value);
    });
  }

  Future<void> _pickDate(ListingFieldSpec field) async {
    final current = field.read(_draft) as DateTime?;
    final picked = await showDatePicker(
      context: context,
      initialDate: current ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted) {
      return;
    }
    final date = DateTime(picked.year, picked.month, picked.day);
    _controllers[field.key]!.text = formatListingDate(date);
    setState(() {
      field.write(_draft, date);
    });
  }

  void _clearDate(ListingFieldSpec field) {
    _controllers[field.key]!.clear();
    setState(() {
      field.write(_draft, null);
    });
  }

  void _addSource() {
    setState(() {
      final source = ListingSourceDraft();
      _draft.sources.add(source);
      _sourceControllers.add(_SourceControllers(source));
    });
  }

  void _removeSource(int index) {
    setState(() {
      _draft.sources.removeAt(index);
      _retiredSourceControllers.add(_sourceControllers.removeAt(index));
    });
  }

  Widget _buildExtraFeesEditor(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: Text(
                listingFieldLabel('extraFees'),
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            TextButton.icon(
              onPressed: _addExtraFee,
              icon: const Icon(Icons.add),
              label: Text(context.t.listingForm.addExtraFee),
            ),
          ],
        ),
        for (var i = 0; i < _draft.extraFees.length; i++)
          _buildExtraFeeEditor(context, i),
        if (_draft.extraFees.isEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(context.t.common.notFilled),
            ),
          ),
      ],
    );
  }

  Widget _buildExtraFeeEditor(BuildContext context, int index) {
    final controllers = _extraFeeControllers[index];
    final fee = _draft.extraFees[index];
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controllers.name,
                      decoration: InputDecoration(
                        labelText: listingFieldLabel('extraFeeName'),
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: (value) {
                        final trimmed = value.trim();
                        setState(() {
                          fee.name = trimmed;
                        });
                      },
                    ),
                  ),
                  IconButton(
                    tooltip: context.t.listingForm.removeExtraFee,
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _removeExtraFee(index),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: controllers.amount,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: InputDecoration(
                  labelText: listingFieldLabel('extraFeeAmount'),
                  suffixText: listingUnitLabel('yuan'),
                  border: const OutlineInputBorder(),
                ),
                validator: (value) {
                  final text = (value ?? '').trim();
                  if (text.isEmpty) {
                    return null;
                  }
                  return double.tryParse(text) == null
                      ? context.t.listingForm.numberInvalid
                      : null;
                },
                onChanged: (value) {
                  final trimmed = value.trim();
                  setState(() {
                    fee.amount = trimmed.isEmpty
                        ? null
                        : double.tryParse(trimmed);
                  });
                },
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<Object>(
                initialValue: fee.period,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: listingFieldLabel('extraFeePeriod'),
                  border: const OutlineInputBorder(),
                  suffixIcon: fee.period != null
                      ? IconButton(
                          tooltip: context.t.common.clear,
                          icon: const Icon(Icons.clear),
                          onPressed: () => _updateExtraFeePeriod(index, null),
                        )
                      : null,
                ),
                hint: Text(context.t.common.notFilled),
                items: [
                  for (final option in FeePeriod.values)
                    DropdownMenuItem<Object>(
                      value: option,
                      child: Text(keyedEnumLabel(option)),
                    ),
                ],
                onChanged: (value) => _updateExtraFeePeriod(index, value),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _updateExtraFeePeriod(int index, Object? value) {
    setState(() {
      _draft.extraFees[index].period = value as FeePeriod?;
    });
  }

  void _addExtraFee() {
    setState(() {
      final fee = ExtraFeeDraft(name: '');
      _draft.extraFees.add(fee);
      _extraFeeControllers.add(_ExtraFeeControllers(fee));
    });
  }

  void _removeExtraFee(int index) {
    setState(() {
      _draft.extraFees.removeAt(index);
      _retiredExtraFeeControllers.add(_extraFeeControllers.removeAt(index));
    });
  }

  Future<void> _save() async {
    if (_saving || !(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    // 两条都没填的来源不保存。
    for (var i = _draft.sources.length - 1; i >= 0; i--) {
      if (!isListingSourceFilled(_draft.sources[i])) {
        _draft.sources.removeAt(i);
        _retiredSourceControllers.add(_sourceControllers.removeAt(i));
      }
    }
    // 名称、金额、周期都没填的固定费用同样不保存。
    for (var i = _draft.extraFees.length - 1; i >= 0; i--) {
      if (!isExtraFeeFilled(_draft.extraFees[i])) {
        _draft.extraFees.removeAt(i);
        _retiredExtraFeeControllers.add(_extraFeeControllers.removeAt(i));
      }
    }

    setState(() => _saving = true);
    try {
      final id = await ref.read(listingRepositoryProvider).saveListing(_draft);
      if (!mounted) {
        return;
      }
      if (_isEditing) {
        Navigator.of(context).pop(true);
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(
            builder: (_) => ListingDetailPage(listingId: id),
          ),
        );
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

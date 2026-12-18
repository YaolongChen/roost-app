import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/location/location_service.dart';
import 'package:roost/data/location/reverse_geocoder.dart';
import 'package:roost/data/media/media_file_store.dart';
import 'package:roost/data/media/media_source.dart';
import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/listing_fields.dart';
import 'package:roost/domain/listing_location.dart';
import 'package:roost/domain/recent_field_values.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';
import 'package:roost/ui/listing_detail_page.dart';
import 'package:roost/ui/listing_enum_labels.dart';
import 'package:roost/ui/listing_field_labels.dart';
import 'package:roost/ui/floor_plan_sketch_page.dart';
import 'package:roost/ui/listing_value_format.dart';
import 'package:roost/ui/media_thumbnail.dart';

/// 定位区块当前正在处理的事情。
enum _LocationActivity { idle, locating, geocoding }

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

class _ApplianceControllers {
  _ApplianceControllers(ApplianceDraft appliance)
    : name = TextEditingController(text: appliance.name),
      quantity = TextEditingController(text: '${appliance.quantity}');

  final TextEditingController name;
  final TextEditingController quantity;

  void dispose() {
    name.dispose();
    quantity.dispose();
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
  final List<_ApplianceControllers> _applianceControllers = [];
  final List<_ApplianceControllers> _retiredApplianceControllers = [];
  final List<TextEditingController> _proControllers = [];
  final List<TextEditingController> _retiredProControllers = [];
  final List<TextEditingController> _conControllers = [];
  final List<TextEditingController> _retiredConControllers = [];
  bool _saving = false;

  /// 定位区块当前在做什么：空闲、正在定位，或正在用已存的坐标回填地址。
  _LocationActivity _locationActivity = _LocationActivity.idle;

  /// 最近一次定位尝试的失败类别；成功或开始新的定位后清空。
  LocationFailureKind? _locationFailure;

  /// 最近一次逆地理编码是否失败（未配置 Key 的情况由 Key 是否配置单独判断）。
  bool _geocodeFailed = false;

  /// 正在从相机/相册导入媒体。
  bool _importingMedia = false;

  /// 表单是否已经成功保存；保存成功后放弃表单不再清理已导入的媒体文件。
  bool _mediaSaved = false;

  /// 用来清掉被移除媒体的沙盒文件；在 initState 里取好，dispose 时也能用。
  late final MediaFileStore _mediaFileStore;

  /// 本次表单会话里新导入、还没保存进数据库的媒体：放弃表单时要删掉它们的文件。
  final List<MediaDraft> _unsavedNewMedia = [];

  /// 编辑已有房源时从草稿里移除的既有媒体：保存成功后才删它们的文件。
  final List<MediaDraft> _removedExistingMedia = [];

  bool get _isEditing => _draft.id != null;

  @override
  void initState() {
    super.initState();
    _draft = widget.initialDraft ?? ListingDraft(name: '');
    _mediaFileStore = ref.read(mediaFileStoreProvider);
    for (final field in listingFields) {
      if (!field.formEditable) {
        continue;
      }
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
    for (final appliance in _draft.appliances) {
      _applianceControllers.add(_ApplianceControllers(appliance));
    }
    for (final item in _draft.pros) {
      _proControllers.add(TextEditingController(text: item));
    }
    for (final item in _draft.cons) {
      _conControllers.add(TextEditingController(text: item));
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
    for (final appliance in _applianceControllers) {
      appliance.dispose();
    }
    for (final appliance in _retiredApplianceControllers) {
      appliance.dispose();
    }
    for (final controller in _proControllers) {
      controller.dispose();
    }
    for (final controller in _retiredProControllers) {
      controller.dispose();
    }
    for (final controller in _conControllers) {
      controller.dispose();
    }
    for (final controller in _retiredConControllers) {
      controller.dispose();
    }
    // 没保存就离开表单：这次新导入的媒体还没进数据库，沙盒里的文件也一起清掉。
    if (!_mediaSaved && _unsavedNewMedia.isNotEmpty) {
      unawaited(_deleteMediaFiles(_unsavedNewMedia));
    }
    super.dispose();
  }

  /// 删掉这些媒体在沙盒里的文件（含缩略图）；失败不提示，下次还有机会清理。
  Future<void> _deleteMediaFiles(Iterable<MediaDraft> media) async {
    final paths = [for (final item in media) ...item.fileRelativePaths];
    if (paths.isEmpty) {
      return;
    }
    try {
      await _mediaFileStore.deleteFiles(paths);
    } catch (_) {
      // 文件清理失败不影响表单主流程。
    }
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
            onPressed:
                _saving ||
                    _importingMedia ||
                    _locationActivity != _LocationActivity.idle
                ? null
                : _save,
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
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _buildGroupSelector(context),
              ),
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

  /// 所属分组：一套房源可以选多个分组，也可以一个都不选。
  Widget _buildGroupSelector(BuildContext context) {
    final groupsAsync = ref.watch(groupsProvider);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.t.fields.groups,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            groupsAsync.when(
              data: (groups) {
                if (groups.isEmpty) {
                  return Text(context.t.listingsPage.groupsEmpty);
                }
                return Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final group in groups)
                      FilterChip(
                        label: Text(group.name),
                        selected: _draft.groupIds.contains(group.id),
                        onSelected: (selected) =>
                            _toggleGroup(group.id, selected),
                      ),
                  ],
                );
              },
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 4),
                child: LinearProgressIndicator(),
              ),
              error: (error, stackTrace) =>
                  Text(context.t.listingsPage.loadFailed),
            ),
          ],
        ),
      ),
    );
  }

  void _toggleGroup(int groupId, bool selected) {
    setState(() {
      if (selected) {
        if (!_draft.groupIds.contains(groupId)) {
          _draft.groupIds.add(groupId);
        }
      } else {
        _draft.groupIds.remove(groupId);
      }
    });
  }

  Widget _buildSection(BuildContext context, ListingSection section) {
    final entries = listingSectionEntries(section);
    final children = <Widget>[];
    for (final entry in entries) {
      switch (entry) {
        case ListingFieldEntry(:final field):
          children.add(_buildField(field));
        case ListingLocationEntry():
          children.add(_buildLocationEditor(context));
        case ListingExtraFeesEntry():
          children.add(_buildExtraFeesEditor(context));
        case ListingAppliancesEntry():
          children.add(_buildAppliancesEditor(context));
        case ListingProsEntry():
          children.add(_buildProsEditor(context));
        case ListingConsEntry():
          children.add(_buildConsEditor(context));
        case ListingMediaEntry():
          children.add(_buildMediaEditor(context));
      }
    }
    if (section == ListingSection.overview) {
      children.add(_buildSourcesEditor(context));
    }
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        key: ValueKey<String>('listing-section-${section.name}'),
        title: Text(listingSectionLabel(section)),
        initiallyExpanded:
            section == ListingSection.overview ||
            section == ListingSection.physical,
        // 折叠后仍保留子控件：Form.validate 只校验树里的字段，
        // 不保留的话折叠分区里的非法输入会绕过校验。
        maintainState: true,
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: children,
      ),
    );
  }

  Widget _buildLocationEditor(BuildContext context) {
    final theme = Theme.of(context);
    final locationStatus = listingLocationStatus(_draft);
    final hasCoordinates = locationStatus != ListingLocationStatus.notLocated;
    final address = _draft.address?.trim() ?? '';
    final hasAddress = locationStatus == ListingLocationStatus.located;
    final geocoderConfigured = ref.watch(reverseGeocoderProvider).isConfigured;
    final busy = _locationActivity != _LocationActivity.idle;

    final statusText = switch (locationStatus) {
      ListingLocationStatus.notLocated => context.t.location.notLocated,
      ListingLocationStatus.addressMissing => context.t.location.addressMissing,
      ListingLocationStatus.located => address,
    };

    final hints = <String>[];
    if (_locationActivity == _LocationActivity.locating) {
      hints.add(context.t.location.locating);
    } else if (_locationActivity == _LocationActivity.geocoding) {
      hints.add(context.t.location.geocoding);
    } else if (_locationFailure == LocationFailureKind.permission) {
      hints.add(context.t.location.permissionHint);
    } else if (_locationFailure == LocationFailureKind.unavailable) {
      hints.add(context.t.location.unavailableHint);
    } else if (locationStatus == ListingLocationStatus.addressMissing) {
      if (!geocoderConfigured) {
        hints.add(context.t.location.keyMissingHint);
      } else if (_geocodeFailed) {
        hints.add(context.t.location.geocodeFailedHint);
      }
    }

    final details = <String>[];
    if (hasCoordinates) {
      details.add(
        '${listingFieldLabel('longitude')} ${formatListingNumber(_draft.longitude!)}  '
        '${listingFieldLabel('latitude')} ${formatListingNumber(_draft.latitude!)}',
      );
      final distance = _draft.nearestDoorDistanceMeters;
      if (distance != null) {
        details.add(
          '${listingFieldLabel('nearestDoorDistanceMeters')} $distance '
          '${listingUnitLabel('meter')}',
        );
      }
    }
    final inaccurate =
        hasCoordinates &&
        addressMayBeInaccurate(_draft.nearestDoorDistanceMeters);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(listingFieldLabel('address'), style: theme.textTheme.titleSmall),
          const SizedBox(height: 4),
          Text(statusText, style: theme.textTheme.bodyLarge),
          for (final detail in details)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(detail, style: theme.textTheme.bodySmall),
            ),
          if (inaccurate)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                context.t.location.addressMayBeInaccurate,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (hasCoordinates && !hasAddress)
                OutlinedButton(
                  onPressed: busy ? null : _retryGeocode,
                  child: Text(context.t.location.retryGeocode),
                ),
              FilledButton.tonalIcon(
                onPressed: busy ? null : _locate,
                icon: Icon(
                  hasCoordinates ? Icons.my_location : Icons.location_searching,
                ),
                label: Text(
                  hasCoordinates
                      ? context.t.location.relocate
                      : context.t.location.getLocation,
                ),
              ),
            ],
          ),
          for (final hint in hints)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(hint, style: theme.textTheme.bodySmall),
            ),
          const SizedBox(height: 8),
          const Divider(height: 1),
        ],
      ),
    );
  }

  Widget _buildField(ListingFieldSpec field) {
    final label = listingFieldLabel(field.key);
    switch (field.kind) {
      case ListingFieldKind.text:
        return _wrapField(
          field,
          TextFormField(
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
        return _wrapField(
          field,
          TextFormField(
            controller: _controllers[field.key],
            keyboardType: const TextInputType.numberWithOptions(signed: true),
            decoration: InputDecoration(
              labelText: label,
              suffixText: listingUnitLabel(field.unitKey),
              helperText: _rangeHelper(field),
              border: const OutlineInputBorder(),
            ),
            validator: (value) => _validateInteger(context, value, field),
            onChanged: (value) => _onNumericChanged(field, value),
          ),
        );
      case ListingFieldKind.real:
        return _wrapField(
          field,
          TextFormField(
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
            validator: (value) => _validateReal(context, value),
            onChanged: (value) => _onNumericChanged(field, value),
          ),
        );
      case ListingFieldKind.enumeration:
        return _wrapField(
          field,
          DropdownButtonFormField<Object>(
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
        return _wrapField(
          field,
          DropdownButtonFormField<Object>(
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
        return _wrapField(
          field,
          TextFormField(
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

  /// 字段控件外层：只有支持快捷值的字段才挂「最近用过的值」，其余只加底部间距。
  Widget _wrapField(ListingFieldSpec field, Widget control) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: recentFieldValueKeys.contains(field.key)
          ? _withRecentValues(field, control)
          : control,
    );
  }

  /// 给目标字段控件加上「最近用过的值」快捷选择；没有快捷值时原样返回控件。
  Widget _withRecentValues(ListingFieldSpec field, Widget control) {
    final recent = ref.watch(recentFieldValuesProvider).value;
    final values = (recent ?? RecentFieldValues.empty).valuesForField(
      field.key,
    );
    if (values.isEmpty) {
      return control;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        control,
        _buildRecentValues(
          context,
          fieldLabel: listingFieldLabel(field.key),
          values: values,
          onSelected: (value) => _applyRecentValue(field, value),
        ),
      ],
    );
  }

  /// 「最近用过」的一排快捷值；值可以是枚举、数字或平台文本。
  Widget _buildRecentValues(
    BuildContext context, {
    required String fieldLabel,
    required List<Object> values,
    required void Function(Object value) onSelected,
  }) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.t.listingForm.recentValues,
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final value in values)
                ActionChip(
                  label: Text(_recentValueLabel(value)),
                  tooltip: context.t.listingForm.recentValueTooltip(
                    field: fieldLabel,
                    value: _recentValueLabel(value),
                  ),
                  visualDensity: VisualDensity.compact,
                  onPressed: () => onSelected(value),
                ),
            ],
          ),
        ],
      ),
    );
  }

  /// 快捷值在控件和快捷项上的显示文本：与表单里已有格式一致。
  String _recentValueLabel(Object value) {
    return switch (value) {
      KeyedEnum enumeration => keyedEnumLabel(enumeration),
      double number => formatListingNumber(number),
      int number => '$number',
      _ => '$value',
    };
  }

  /// 选中标量字段的快捷值：同步草稿和输入框/下拉显示。
  void _applyRecentValue(ListingFieldSpec field, Object value) {
    final controller = _controllers[field.key];
    if (controller != null) {
      controller.text = _recentValueLabel(value);
    }
    _updateField(field, value);
  }

  /// 选中来源平台的快捷值：只改这一行的平台，不动链接或备注。
  void _applyRecentSourcePlatform(int index, String platform) {
    _sourceControllers[index].platform.text = platform;
    setState(() {
      _draft.sources[index].platform = platform;
    });
  }

  String? _rangeHelper(ListingFieldSpec field) {
    final min = field.minValue;
    final max = field.maxValue;
    if (min == null || max == null) {
      return null;
    }
    return '$min–$max';
  }

  String? _validateInteger(
    BuildContext context,
    String? value,
    ListingFieldSpec field,
  ) {
    final text = (value ?? '').trim();
    if (text.isEmpty) {
      return null;
    }
    final parsed = int.tryParse(text);
    if (parsed == null) {
      return context.t.listingForm.integerInvalid;
    }
    final min = field.minValue;
    final max = field.maxValue;
    if ((min != null && parsed < min) || (max != null && parsed > max)) {
      return context.t.listingForm.integerRangeInvalid(
        min: min ?? parsed,
        max: max ?? parsed,
      );
    }
    return null;
  }

  String? _validatePositiveInteger(BuildContext context, String? value) {
    final parsed = int.tryParse((value ?? '').trim());
    return parsed == null || parsed < 1
        ? context.t.listingForm.positiveIntegerInvalid
        : null;
  }

  String? _validateReal(BuildContext context, String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) {
      return null;
    }
    return double.tryParse(text) == null
        ? context.t.listingForm.numberInvalid
        : null;
  }

  InputDecoration _dropdownDecoration(ListingFieldSpec field, String label) {
    return _selectDecoration(
      context,
      label,
      canClear: field.clearable && field.read(_draft) != null,
      onClear: () => _updateField(field, null),
    );
  }

  InputDecoration _selectDecoration(
    BuildContext context,
    String label, {
    required bool canClear,
    required VoidCallback onClear,
  }) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      suffixIcon: canClear
          ? IconButton(
              tooltip: context.t.common.clear,
              icon: const Icon(Icons.clear),
              onPressed: onClear,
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
    final recentPlatforms =
        (ref.watch(recentFieldValuesProvider).value ?? RecentFieldValues.empty)
            .sourcePlatforms;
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
              if (recentPlatforms.isNotEmpty)
                _buildRecentValues(
                  context,
                  fieldLabel: listingFieldLabel('sourcePlatform'),
                  values: recentPlatforms,
                  onSelected: (value) =>
                      _applyRecentSourcePlatform(index, value as String),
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
                validator: (value) => _validateReal(context, value),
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
                decoration: _selectDecoration(
                  context,
                  listingFieldLabel('extraFeePeriod'),
                  canClear: fee.period != null,
                  onClear: () => _updateExtraFeePeriod(index, null),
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

  Widget _buildAppliancesEditor(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: Text(
                listingFieldLabel('appliances'),
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            TextButton.icon(
              onPressed: _addAppliance,
              icon: const Icon(Icons.add),
              label: Text(context.t.listingForm.addAppliance),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              context.t.listingForm.presetAppliances,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final preset in appliancePresetNames())
              FilterChip(
                label: Text(preset),
                selected: _draft.appliances.any(
                  (appliance) => appliance.name.trim() == preset,
                ),
                onSelected: (selected) =>
                    _togglePresetAppliance(preset, selected),
              ),
          ],
        ),
        const SizedBox(height: 8),
        for (var i = 0; i < _draft.appliances.length; i++)
          _buildApplianceEditor(context, i),
        if (_draft.appliances.isEmpty)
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

  Widget _buildApplianceEditor(BuildContext context, int index) {
    final controllers = _applianceControllers[index];
    final appliance = _draft.appliances[index];
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: TextFormField(
              controller: controllers.name,
              decoration: InputDecoration(
                labelText: listingFieldLabel('applianceName'),
                border: const OutlineInputBorder(),
              ),
              onChanged: (value) {
                final trimmed = value.trim();
                setState(() {
                  appliance.name = trimmed;
                });
              },
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 96,
            child: TextFormField(
              controller: controllers.quantity,
              keyboardType: const TextInputType.numberWithOptions(signed: true),
              decoration: InputDecoration(
                labelText: listingFieldLabel('applianceQuantity'),
                border: const OutlineInputBorder(),
              ),
              validator: (value) => _validatePositiveInteger(context, value),
              onChanged: (value) {
                final parsed = int.tryParse(value.trim());
                setState(() {
                  if (parsed != null) {
                    appliance.quantity = parsed;
                  }
                });
              },
            ),
          ),
          IconButton(
            tooltip: context.t.listingForm.removeAppliance,
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _removeAppliance(index),
          ),
        ],
      ),
    );
  }

  void _togglePresetAppliance(String preset, bool selected) {
    setState(() {
      if (selected) {
        final exists = _draft.appliances.any(
          (appliance) => appliance.name.trim() == preset,
        );
        if (!exists) {
          final appliance = ApplianceDraft(name: preset);
          _draft.appliances.add(appliance);
          _applianceControllers.add(_ApplianceControllers(appliance));
        }
        return;
      }
      for (var i = _draft.appliances.length - 1; i >= 0; i--) {
        if (_draft.appliances[i].name.trim() == preset) {
          _draft.appliances.removeAt(i);
          _retiredApplianceControllers.add(_applianceControllers.removeAt(i));
        }
      }
    });
  }

  void _addAppliance() {
    setState(() {
      final appliance = ApplianceDraft(name: '');
      _draft.appliances.add(appliance);
      _applianceControllers.add(_ApplianceControllers(appliance));
    });
  }

  void _removeAppliance(int index) {
    setState(() {
      _draft.appliances.removeAt(index);
      _retiredApplianceControllers.add(_applianceControllers.removeAt(index));
    });
  }

  Widget _buildMediaEditor(BuildContext context) {
    final theme = Theme.of(context);
    // 照片视频和草图分成两个列表：先按类型把下标分到两边。
    final photoAndVideoIndexes = <int>[];
    final floorPlanIndexes = <int>[];
    for (var i = 0; i < _draft.media.length; i++) {
      final isFloorPlan = _draft.media[i].kind == MediaKind.floorPlan;
      (isFloorPlan ? floorPlanIndexes : photoAndVideoIndexes).add(i);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 4),
        Text(listingFieldLabel('media'), style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: _importingMedia
                  ? null
                  : () => _importMedia(MediaKind.photo, MediaOrigin.camera),
              icon: const Icon(Icons.photo_camera_outlined),
              label: Text(context.t.media.takePhoto),
            ),
            OutlinedButton.icon(
              onPressed: _importingMedia
                  ? null
                  : () => _importMedia(MediaKind.photo, MediaOrigin.gallery),
              icon: const Icon(Icons.photo_library_outlined),
              label: Text(context.t.media.importPhotos),
            ),
            OutlinedButton.icon(
              onPressed: _importingMedia
                  ? null
                  : () => _importMedia(MediaKind.video, MediaOrigin.camera),
              icon: const Icon(Icons.videocam_outlined),
              label: Text(context.t.media.recordVideo),
            ),
            OutlinedButton.icon(
              onPressed: _importingMedia
                  ? null
                  : () => _importMedia(MediaKind.video, MediaOrigin.gallery),
              icon: const Icon(Icons.video_library_outlined),
              label: Text(context.t.media.importVideos),
            ),
          ],
        ),
        if (_importingMedia)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              children: [
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 8),
                Text(context.t.media.importing),
              ],
            ),
          ),
        const SizedBox(height: 8),
        for (final index in photoAndVideoIndexes)
          _buildMediaItem(context, index),
        if (photoAndVideoIndexes.isEmpty) _buildMediaNotFilled(context),
        const SizedBox(height: 12),
        Text(
          context.t.enums.mediaKind.floorPlan,
          style: theme.textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: _importingMedia ? null : _drawSketch,
              icon: const Icon(Icons.draw_outlined),
              label: Text(context.t.floorPlan.drawSketch),
            ),
            OutlinedButton.icon(
              onPressed: _importingMedia
                  ? null
                  : () => _importMedia(MediaKind.floorPlan, MediaOrigin.camera),
              icon: const Icon(Icons.photo_camera_outlined),
              label: Text(context.t.floorPlan.takeSketch),
            ),
            OutlinedButton.icon(
              onPressed: _importingMedia
                  ? null
                  : () =>
                        _importMedia(MediaKind.floorPlan, MediaOrigin.gallery),
              icon: const Icon(Icons.photo_library_outlined),
              label: Text(context.t.floorPlan.importSketches),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final index in floorPlanIndexes) _buildMediaItem(context, index),
        if (floorPlanIndexes.isEmpty) _buildMediaNotFilled(context),
      ],
    );
  }

  Widget _buildMediaNotFilled(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(context.t.common.notFilled),
      ),
    );
  }

  Widget _buildMediaItem(BuildContext context, int index) {
    final media = _draft.media[index];
    final theme = Theme.of(context);
    final kindLabel = media.kind.label;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: theme.colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: SizedBox(
                  width: 88,
                  height: 72,
                  child: MediaThumbnail(media: media),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(kindLabel, style: theme.textTheme.titleSmall),
                        if (media.isCover)
                          const Padding(
                            padding: EdgeInsets.only(left: 8),
                            child: MediaCoverBadge(),
                          ),
                        const Spacer(),
                        IconButton(
                          tooltip: context.t.media.deleteTooltip(
                            kind: kindLabel,
                          ),
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => _removeMedia(index),
                        ),
                      ],
                    ),
                    if (media.kind == MediaKind.photo) ...[
                      Wrap(
                        spacing: 6,
                        runSpacing: 2,
                        children: [
                          for (final tag in SpaceTag.values)
                            FilterChip(
                              label: Text(tag.label),
                              selected: media.spaceTags?.contains(tag) ?? false,
                              onSelected: (selected) =>
                                  _toggleTag(media, tag, selected),
                            ),
                        ],
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: () => _toggleCover(media),
                          icon: Icon(
                            media.isCover ? Icons.star : Icons.star_border,
                          ),
                          label: Text(
                            media.isCover
                                ? context.t.media.unsetCover
                                : context.t.media.setCover,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _importMedia(MediaKind kind, MediaOrigin origin) async {
    if (_importingMedia) {
      return;
    }
    setState(() => _importingMedia = true);
    final source = ref.read(mediaSourceProvider);
    final importer = ref.read(mediaImporterProvider);
    final imported = <MediaDraft>[];
    var failed = false;
    try {
      final picked = switch (kind) {
        MediaKind.photo => await source.pickPhotos(origin: origin),
        MediaKind.video => await source.pickVideos(origin: origin),
        MediaKind.floorPlan => await source.pickFloorPlans(origin: origin),
      };
      for (final file in picked) {
        final result = await importer.importPicked(file);
        imported.add(
          MediaDraft(
            kind: result.kind,
            relativePath: result.relativePath,
            thumbnailRelativePath: result.thumbnailRelativePath,
          ),
        );
      }
    } catch (_) {
      failed = true;
    }
    if (!mounted) {
      unawaited(_deleteMediaFiles(imported));
      return;
    }
    setState(() {
      _draft.media.addAll(imported);
      _unsavedNewMedia.addAll(imported);
      _importingMedia = false;
    });
    if (failed) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.t.media.importFailed)));
    }
  }

  /// 打开白板手绘一张草图。
  ///
  /// 保存后草图写进沙盒并加进这份草稿；没保存就返回时什么都不留。
  Future<void> _drawSketch() async {
    if (_importingMedia) {
      return;
    }
    final sketch = await Navigator.of(context).push<MediaDraft>(
      MaterialPageRoute<MediaDraft>(
        builder: (_) => const FloorPlanSketchPage(),
      ),
    );
    if (sketch == null) {
      return;
    }
    if (!mounted) {
      unawaited(_deleteMediaFiles([sketch]));
      return;
    }
    setState(() {
      _draft.media.add(sketch);
      _unsavedNewMedia.add(sketch);
    });
  }

  void _removeMedia(int index) {
    setState(() {
      final media = _draft.media.removeAt(index);
      if (media.id == null) {
        _unsavedNewMedia.remove(media);
        unawaited(_deleteMediaFiles([media]));
      } else {
        _removedExistingMedia.add(media);
      }
    });
  }

  void _toggleTag(MediaDraft media, SpaceTag tag, bool selected) {
    setState(() {
      final tags = [...?media.spaceTags];
      if (selected) {
        if (!tags.contains(tag)) {
          tags.add(tag);
        }
      } else {
        tags.remove(tag);
      }
      tags.sort((a, b) => a.index.compareTo(b.index));
      media.spaceTags = tags.isEmpty ? null : tags;
    });
  }

  /// 指定一张照片当封面；再点一次取消。视频不允许当封面。
  void _toggleCover(MediaDraft media) {
    if (media.kind != MediaKind.photo) {
      return;
    }
    setState(() {
      final makeCover = !media.isCover;
      for (final item in _draft.media) {
        item.isCover = makeCover && identical(item, media);
      }
    });
  }

  Widget _buildProsEditor(BuildContext context) {
    return _buildSentenceListEditor(
      context,
      title: listingFieldLabel('pros'),
      itemLabel: listingFieldLabel('prosItem'),
      addLabel: context.t.listingForm.addPro,
      removeTooltip: context.t.listingForm.removePro,
      items: _draft.pros,
      controllers: _proControllers,
      onAdd: () => _addSentence(_draft.pros, _proControllers),
      onRemove: (index) => _removeSentence(
        _draft.pros,
        _proControllers,
        _retiredProControllers,
        index,
      ),
    );
  }

  Widget _buildConsEditor(BuildContext context) {
    return _buildSentenceListEditor(
      context,
      title: listingFieldLabel('cons'),
      itemLabel: listingFieldLabel('consItem'),
      addLabel: context.t.listingForm.addCon,
      removeTooltip: context.t.listingForm.removeCon,
      items: _draft.cons,
      controllers: _conControllers,
      onAdd: () => _addSentence(_draft.cons, _conControllers),
      onRemove: (index) => _removeSentence(
        _draft.cons,
        _conControllers,
        _retiredConControllers,
        index,
      ),
    );
  }

  Widget _buildSentenceListEditor(
    BuildContext context, {
    required String title,
    required String itemLabel,
    required String addLabel,
    required String removeTooltip,
    required List<String> items,
    required List<TextEditingController> controllers,
    required VoidCallback onAdd,
    required void Function(int index) onRemove,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: Text(title, style: Theme.of(context).textTheme.titleSmall),
            ),
            TextButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: Text(addLabel),
            ),
          ],
        ),
        for (var i = 0; i < items.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controllers[i],
                    decoration: InputDecoration(
                      labelText: itemLabel,
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      final trimmed = value.trim();
                      setState(() {
                        items[i] = trimmed;
                      });
                    },
                  ),
                ),
                IconButton(
                  tooltip: removeTooltip,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => onRemove(i),
                ),
              ],
            ),
          ),
        if (items.isEmpty)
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

  void _addSentence(
    List<String> items,
    List<TextEditingController> controllers,
  ) {
    setState(() {
      items.add('');
      controllers.add(TextEditingController(text: ''));
    });
  }

  void _removeSentence(
    List<String> items,
    List<TextEditingController> controllers,
    List<TextEditingController> retiredControllers,
    int index,
  ) {
    setState(() {
      items.removeAt(index);
      retiredControllers.add(controllers.removeAt(index));
    });
  }

  bool get _hasCoordinates =>
      _draft.longitude != null && _draft.latitude != null;

  Future<bool> _confirmRelocate() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.t.location.relocateTitle),
        content: Text(dialogContext.t.location.relocateMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(dialogContext.t.location.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(dialogContext.t.location.confirm),
          ),
        ],
      ),
    );
    return confirmed == true;
  }

  /// 清空经纬度与全部地址信息，回到未定位。
  void _clearLocation() {
    _draft.longitude = null;
    _draft.latitude = null;
    _draft.address = null;
    _draft.fullAddressText = null;
    _draft.nearestDoorDistanceMeters = null;
  }

  /// 点「获取位置」或「重新定位」：已有坐标时先确认，确认后才取新位置。
  Future<void> _locate() async {
    if (_locationActivity != _LocationActivity.idle) {
      return;
    }
    if (_hasCoordinates) {
      final confirmed = await _confirmRelocate();
      if (!confirmed || !mounted) {
        return;
      }
    }
    setState(() {
      _locationActivity = _LocationActivity.locating;
      _locationFailure = null;
      _geocodeFailed = false;
    });

    final result = await ref.read(locationServiceProvider).locate();
    if (!mounted) {
      return;
    }
    switch (result) {
      case LocationFix(:final latitude, :final longitude):
        setState(() {
          // 新坐标先存下，旧地址和旧距离立即作废，等逆地理编码回填。
          _clearLocation();
          _draft.longitude = longitude;
          _draft.latitude = latitude;
        });
        await _geocodeWithStoredCoordinates();
      case LocationPermissionDenied():
      case LocationNotPrecise():
      case LocationUnavailable():
      case LocationTimedOut():
        setState(() {
          _locationActivity = _LocationActivity.idle;
          _locationFailure = result.failureKind;
          _geocodeFailed = false;
          // spec/ADR：定位失败、未授权或只给了大致位置时，经纬度与地址都为空。
          _clearLocation();
        });
    }
  }

  /// 用已存的坐标重试回填地址，不重新定位。
  Future<void> _retryGeocode() async {
    if (_locationActivity != _LocationActivity.idle || !_hasCoordinates) {
      return;
    }
    await _geocodeWithStoredCoordinates();
  }

  Future<void> _geocodeWithStoredCoordinates() async {
    final longitude = _draft.longitude;
    final latitude = _draft.latitude;
    if (longitude == null || latitude == null) {
      return;
    }
    setState(() {
      _locationActivity = _LocationActivity.geocoding;
      _locationFailure = null;
      _geocodeFailed = false;
    });

    final result = await ref
        .read(reverseGeocoderProvider)
        .reverseGeocode(longitude: longitude, latitude: latitude);
    if (!mounted) {
      return;
    }
    if (_draft.longitude != longitude || _draft.latitude != latitude) {
      setState(() => _locationActivity = _LocationActivity.idle);
      return;
    }
    switch (result) {
      case GeocodedAddress(
        :final address,
        :final fullAddressText,
        :final nearestDoorDistanceMeters,
      ):
        setState(() {
          _locationActivity = _LocationActivity.idle;
          _draft.address = address;
          _draft.fullAddressText = fullAddressText;
          _draft.nearestDoorDistanceMeters = nearestDoorDistanceMeters;
        });
      case ReverseGeocoderNotConfigured():
        setState(() => _locationActivity = _LocationActivity.idle);
      case ReverseGeocodeFailed():
        setState(() {
          _locationActivity = _LocationActivity.idle;
          _geocodeFailed = true;
        });
    }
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
    // 名称为空的家电空行不保存。
    for (var i = _draft.appliances.length - 1; i >= 0; i--) {
      if (!isApplianceFilled(_draft.appliances[i])) {
        _draft.appliances.removeAt(i);
        _retiredApplianceControllers.add(_applianceControllers.removeAt(i));
      }
    }
    // 空的优点、缺点行不保存。
    for (var i = _draft.pros.length - 1; i >= 0; i--) {
      if (!isShortSentenceFilled(_draft.pros[i])) {
        _draft.pros.removeAt(i);
        _retiredProControllers.add(_proControllers.removeAt(i));
      }
    }
    for (var i = _draft.cons.length - 1; i >= 0; i--) {
      if (!isShortSentenceFilled(_draft.cons[i])) {
        _draft.cons.removeAt(i);
        _retiredConControllers.add(_conControllers.removeAt(i));
      }
    }
    // 表单打开期间被删掉的分组不再保存。
    final currentGroups = ref.read(groupsProvider).value;
    if (currentGroups != null) {
      final existingIds = {for (final group in currentGroups) group.id};
      _draft.groupIds.removeWhere((id) => !existingIds.contains(id));
    }

    setState(() => _saving = true);
    try {
      final id = await ref.read(listingRepositoryProvider).saveListing(_draft);
      _mediaSaved = true;
      final removedMedia = [..._removedExistingMedia];
      _removedExistingMedia.clear();
      if (removedMedia.isNotEmpty) {
        await _deleteMediaFiles(removedMedia);
      }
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

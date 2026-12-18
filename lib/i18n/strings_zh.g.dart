///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsZh = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.zh,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <zh>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$app$zh app = Translations$app$zh._(_root);
	late final Translations$nav$zh nav = Translations$nav$zh._(_root);
	late final Translations$common$zh common = Translations$common$zh._(_root);
	late final Translations$listingsPage$zh listingsPage = Translations$listingsPage$zh._(_root);
	late final Translations$groupList$zh groupList = Translations$groupList$zh._(_root);
	late final Translations$settingsPage$zh settingsPage = Translations$settingsPage$zh._(_root);
	late final Translations$sections$zh sections = Translations$sections$zh._(_root);
	late final Translations$fields$zh fields = Translations$fields$zh._(_root);
	late final Translations$units$zh units = Translations$units$zh._(_root);
	late final Translations$appliancePresets$zh appliancePresets = Translations$appliancePresets$zh._(_root);
	late final Translations$listingForm$zh listingForm = Translations$listingForm$zh._(_root);
	late final Translations$listingDetail$zh listingDetail = Translations$listingDetail$zh._(_root);
	late final Translations$location$zh location = Translations$location$zh._(_root);
	late final Translations$media$zh media = Translations$media$zh._(_root);
	late final Translations$floorPlan$zh floorPlan = Translations$floorPlan$zh._(_root);
	late final Translations$listingDelete$zh listingDelete = Translations$listingDelete$zh._(_root);
	late final Translations$comparison$zh comparison = Translations$comparison$zh._(_root);
	late final Translations$enums$zh enums = Translations$enums$zh._(_root);
}

// Path: app
class Translations$app$zh {
	Translations$app$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: 'Roost'
	String get title => 'Roost';
}

// Path: nav
class Translations$nav$zh {
	Translations$nav$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '房源'
	String get listings => '房源';

	/// zh: '设置'
	String get settings => '设置';
}

// Path: common
class Translations$common$zh {
	Translations$common$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '未填'
	String get notFilled => '未填';

	/// zh: '是'
	String get yes => '是';

	/// zh: '否'
	String get no => '否';

	/// zh: '清空'
	String get clear => '清空';
}

// Path: listingsPage
class Translations$listingsPage$zh {
	Translations$listingsPage$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '房源'
	String get title => '房源';

	/// zh: '房源列表'
	String get listTab => '房源列表';

	/// zh: '分组列表'
	String get groupsTab => '分组列表';

	/// zh: '新建房源'
	String get newListing => '新建房源';

	/// zh: '还没有房源'
	String get empty => '还没有房源';

	/// zh: '还没有分组'
	String get groupsEmpty => '还没有分组';

	/// zh: '未分组'
	String get ungrouped => '未分组';

	/// zh: '没有符合条件的房源'
	String get noMatchingListings => '没有符合条件的房源';

	/// zh: '加载失败'
	String get loadFailed => '加载失败';

	/// zh: '搜索名称或地址'
	String get search => '搜索名称或地址';

	/// zh: '排序'
	String get sort => '排序';

	late final Translations$listingsPage$sortOptions$zh sortOptions = Translations$listingsPage$sortOptions$zh._(_root);

	/// zh: '切换为从高到低'
	String get sortSwitchHighToLow => '切换为从高到低';

	/// zh: '切换为从低到高'
	String get sortSwitchLowToHigh => '切换为从低到高';

	/// zh: '切换为从近到远'
	String get sortSwitchNewestFirst => '切换为从近到远';

	/// zh: '切换为从远到近'
	String get sortSwitchOldestFirst => '切换为从远到近';

	/// zh: '筛选'
	String get filters => '筛选';

	/// zh: '筛选（$count 项）'
	String filtersActive({required Object count}) => '筛选（${count} 项）';

	/// zh: '最低月租'
	String get minRent => '最低月租';

	/// zh: '最高月租'
	String get maxRent => '最高月租';

	/// zh: '请输入数字'
	String get rentInvalid => '请输入数字';

	/// zh: '清空筛选'
	String get clearFilters => '清空筛选';

	/// zh: '$name的封面'
	String coverOf({required Object name}) => '${name}的封面';
}

// Path: groupList
class Translations$groupList$zh {
	Translations$groupList$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '新建分组'
	String get newGroup => '新建分组';

	/// zh: '重命名分组'
	String get renameGroup => '重命名分组';

	/// zh: '删除分组'
	String get deleteGroup => '删除分组';

	/// zh: '分组名称'
	String get groupName => '分组名称';

	/// zh: '创建'
	String get create => '创建';

	/// zh: '保存'
	String get save => '保存';

	/// zh: '取消'
	String get cancel => '取消';

	/// zh: '删除'
	String get delete => '删除';

	/// zh: '请填写分组名称'
	String get nameRequired => '请填写分组名称';

	/// zh: '分组名称已存在'
	String get nameTaken => '分组名称已存在';

	/// zh: '保存失败'
	String get saveFailed => '保存失败';

	/// zh: '删除失败'
	String get deleteFailed => '删除失败';

	/// zh: '删除后，房源仍会保留，只是不再属于这个分组。'
	String get deleteMessage => '删除后，房源仍会保留，只是不再属于这个分组。';

	/// zh: '重命名分组「$name」'
	String renameTooltip({required Object name}) => '重命名分组「${name}」';

	/// zh: '删除分组「$name」'
	String deleteTooltip({required Object name}) => '删除分组「${name}」';
}

// Path: settingsPage
class Translations$settingsPage$zh {
	Translations$settingsPage$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '设置'
	String get title => '设置';

	/// zh: '导出备份'
	String get exportBackup => '导出备份';

	/// zh: '把全部数据和媒体打包成 ZIP，通过系统分享发出'
	String get exportBackupHint => '把全部数据和媒体打包成 ZIP，通过系统分享发出';

	/// zh: '导入备份'
	String get importBackup => '导入备份';

	/// zh: '从 ZIP 备份文件恢复数据'
	String get importBackupHint => '从 ZIP 备份文件恢复数据';

	/// zh: '正在导出…'
	String get exporting => '正在导出…';

	/// zh: '正在导入…'
	String get importing => '正在导入…';

	/// zh: '备份已生成并分享'
	String get exportDone => '备份已生成并分享';

	/// zh: '导出失败，请重试'
	String get exportFailed => '导出失败，请重试';

	/// zh: '无法导入'
	String get importFailedTitle => '无法导入';

	/// zh: '导入失败，请重试'
	String get importFailed => '导入失败，请重试';

	/// zh: '导入完成'
	String get importDone => '导入完成';

	/// zh: '确定'
	String get ok => '确定';

	/// zh: '导入备份'
	String get importModeTitle => '导入备份';

	/// zh: '选择导入方式： 整体覆盖：清空现有全部数据，再写入导入包的内容。 合并：房源和媒体按 ID 覆盖，分组按名称合并。'
	String get importModeMessage => '选择导入方式：\n整体覆盖：清空现有全部数据，再写入导入包的内容。\n合并：房源和媒体按 ID 覆盖，分组按名称合并。';

	/// zh: '合并'
	String get importModeMerge => '合并';

	/// zh: '整体覆盖'
	String get importModeReplace => '整体覆盖';

	/// zh: '取消'
	String get cancel => '取消';

	/// zh: '合并导入'
	String get mergeConfirmTitle => '合并导入';

	/// zh: '将覆盖 $listings 条房源、$media 条媒体，分组按名称合并。确定继续吗？'
	String mergeConfirmMessage({required Object listings, required Object media}) => '将覆盖 ${listings} 条房源、${media} 条媒体，分组按名称合并。确定继续吗？';

	/// zh: '确定'
	String get mergeConfirm => '确定';

	/// zh: '无法读取导入文件：ZIP 文件已损坏或格式不正确。'
	String get importErrorCorruptedZip => '无法读取导入文件：ZIP 文件已损坏或格式不正确。';

	/// zh: '导入包里缺少备份清单（backup.json），无法导入。'
	String get importErrorMissingManifest => '导入包里缺少备份清单（backup.json），无法导入。';

	/// zh: '备份清单损坏或缺少版本信息，无法导入。'
	String get importErrorInvalidManifest => '备份清单损坏或缺少版本信息，无法导入。';

	/// zh: '备份文件版本不兼容：文件版本为 $version，当前应用只支持版本 $supported。'
	String importErrorUnsupportedVersion({required Object version, required Object supported}) => '备份文件版本不兼容：文件版本为 ${version}，当前应用只支持版本 ${supported}。';

	/// zh: '导入包里有不合法的文件路径，已拒绝导入。'
	String get importErrorInvalidEntryName => '导入包里有不合法的文件路径，已拒绝导入。';

	/// zh: '导入包缺少媒体文件，数据不完整，已拒绝导入。'
	String get importErrorMissingMedia => '导入包缺少媒体文件，数据不完整，已拒绝导入。';

	/// zh: '备份数据格式不正确或内容不完整，已拒绝导入。'
	String get importErrorInvalidData => '备份数据格式不正确或内容不完整，已拒绝导入。';
}

// Path: sections
class Translations$sections$zh {
	Translations$sections$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '基础概况与区位'
	String get overview => '基础概况与区位';

	/// zh: '房屋物理参数'
	String get physical => '房屋物理参数';

	/// zh: '费用与租约条款'
	String get costs => '费用与租约条款';

	/// zh: '室内配置与现场验房'
	String get inspection => '室内配置与现场验房';

	/// zh: '多媒体与主观决策'
	String get media => '多媒体与主观决策';
}

// Path: fields
class Translations$fields$zh {
	Translations$fields$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '名称'
	String get name => '名称';

	/// zh: '地址'
	String get address => '地址';

	/// zh: '经度'
	String get longitude => '经度';

	/// zh: '纬度'
	String get latitude => '纬度';

	/// zh: '到最近门址的距离'
	String get nearestDoorDistanceMeters => '到最近门址的距离';

	/// zh: '完整地址原文'
	String get fullAddressText => '完整地址原文';

	/// zh: '所属分组'
	String get groups => '所属分组';

	/// zh: '出租类型'
	String get rentalType => '出租类型';

	/// zh: '房东类型'
	String get landlordType => '房东类型';

	/// zh: '看房状态'
	String get viewingStatus => '看房状态';

	/// zh: '看房日期'
	String get viewingDate => '看房日期';

	/// zh: '出租方姓名/称呼'
	String get landlordName => '出租方姓名/称呼';

	/// zh: '出租方电话'
	String get landlordPhone => '出租方电话';

	/// zh: '出租方微信'
	String get landlordWechat => '出租方微信';

	/// zh: '出租方备注'
	String get landlordContactNote => '出租方备注';

	/// zh: '房源来源'
	String get sources => '房源来源';

	/// zh: '平台'
	String get sourcePlatform => '平台';

	/// zh: '链接或备注'
	String get sourceLinkOrNote => '链接或备注';

	/// zh: '建筑面积'
	String get buildingArea => '建筑面积';

	/// zh: '户型'
	String get layout => '户型';

	/// zh: '室'
	String get layoutRooms => '室';

	/// zh: '厅'
	String get layoutHalls => '厅';

	/// zh: '卫'
	String get layoutBathrooms => '卫';

	/// zh: '所在楼层'
	String get floor => '所在楼层';

	/// zh: '总楼层'
	String get totalFloors => '总楼层';

	/// zh: '是否有电梯'
	String get hasElevator => '是否有电梯';

	/// zh: '主采光朝向'
	String get orientation => '主采光朝向';

	/// zh: '装修程度'
	String get decorationLevel => '装修程度';

	/// zh: '阳台'
	String get balcony => '阳台';

	/// zh: '厨房'
	String get kitchenType => '厨房';

	/// zh: '卫生间数量'
	String get bathroomCount => '卫生间数量';

	/// zh: '卫生间类型'
	String get bathroomType => '卫生间类型';

	/// zh: '干湿分离'
	String get bathroomWetDrySeparated => '干湿分离';

	/// zh: '月租'
	String get monthlyRent => '月租';

	/// zh: '押金月数'
	String get depositMonths => '押金月数';

	/// zh: '付款周期月数'
	String get paymentCycleMonths => '付款周期月数';

	/// zh: '水费计费方式'
	String get waterBillingMethod => '水费计费方式';

	/// zh: '水费单价'
	String get waterUnitPrice => '水费单价';

	/// zh: '水费月均估算'
	String get waterMonthlyEstimate => '水费月均估算';

	/// zh: '电费计费方式'
	String get electricityBillingMethod => '电费计费方式';

	/// zh: '电费单价'
	String get electricityUnitPrice => '电费单价';

	/// zh: '电费月均估算'
	String get electricityMonthlyEstimate => '电费月均估算';

	/// zh: '额外固定费用'
	String get extraFees => '额外固定费用';

	/// zh: '费用名称'
	String get extraFeeName => '费用名称';

	/// zh: '金额'
	String get extraFeeAmount => '金额';

	/// zh: '周期'
	String get extraFeePeriod => '周期';

	/// zh: '中介费类型'
	String get agencyFeeType => '中介费类型';

	/// zh: '中介费数值'
	String get agencyFeeValue => '中介费数值';

	/// zh: '最短起租期'
	String get minLeaseMonths => '最短起租期';

	/// zh: '可入住日期'
	String get availableFrom => '可入住日期';

	/// zh: '家电清单'
	String get appliances => '家电清单';

	/// zh: '家电名称'
	String get applianceName => '家电名称';

	/// zh: '数量'
	String get applianceQuantity => '数量';

	/// zh: '采光白天等级'
	String get daylightDayLevel => '采光白天等级';

	/// zh: '采光白天照度'
	String get daylightDayLux => '采光白天照度';

	/// zh: '采光白天备注'
	String get daylightDayNote => '采光白天备注';

	/// zh: '采光夜间等级'
	String get daylightNightLevel => '采光夜间等级';

	/// zh: '采光夜间照度'
	String get daylightNightLux => '采光夜间照度';

	/// zh: '采光夜间备注'
	String get daylightNightNote => '采光夜间备注';

	/// zh: '噪音白天等级'
	String get noiseDayLevel => '噪音白天等级';

	/// zh: '噪音白天分贝'
	String get noiseDayDb => '噪音白天分贝';

	/// zh: '噪音白天备注'
	String get noiseDayNote => '噪音白天备注';

	/// zh: '噪音夜间等级'
	String get noiseNightLevel => '噪音夜间等级';

	/// zh: '噪音夜间分贝'
	String get noiseNightDb => '噪音夜间分贝';

	/// zh: '噪音夜间备注'
	String get noiseNightNote => '噪音夜间备注';

	/// zh: '卫生状况等级'
	String get hygieneLevel => '卫生状况等级';

	/// zh: '卫生状况备注'
	String get hygieneNote => '卫生状况备注';

	/// zh: '水压等级'
	String get waterPressureLevel => '水压等级';

	/// zh: '水压备注'
	String get waterPressureNote => '水压备注';

	/// zh: '排水等级'
	String get drainageLevel => '排水等级';

	/// zh: '排水备注'
	String get drainageNote => '排水备注';

	/// zh: '照片与视频'
	String get media => '照片与视频';

	/// zh: '出租方印象'
	String get landlordImpression => '出租方印象';

	/// zh: '优点'
	String get pros => '优点';

	/// zh: '优点条目'
	String get prosItem => '优点条目';

	/// zh: '缺点'
	String get cons => '缺点';

	/// zh: '缺点条目'
	String get consItem => '缺点条目';

	/// zh: '综合评分'
	String get overallRating => '综合评分';
}

// Path: units
class Translations$units$zh {
	Translations$units$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '元'
	String get yuan => '元';

	/// zh: '月'
	String get month => '月';

	/// zh: '平方米'
	String get squareMeter => '平方米';

	/// zh: '分'
	String get point => '分';

	/// zh: '室'
	String get room => '室';

	/// zh: '厅'
	String get hall => '厅';

	/// zh: '卫'
	String get bathroom => '卫';

	/// zh: '层'
	String get floor => '层';

	/// zh: 'lux'
	String get lux => 'lux';

	/// zh: 'dB'
	String get decibel => 'dB';

	/// zh: '米'
	String get meter => '米';
}

// Path: appliancePresets
class Translations$appliancePresets$zh {
	Translations$appliancePresets$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '空调'
	String get airConditioner => '空调';

	/// zh: '冰箱'
	String get fridge => '冰箱';

	/// zh: '洗衣机'
	String get washingMachine => '洗衣机';

	/// zh: '热水器'
	String get waterHeater => '热水器';

	/// zh: '电视'
	String get television => '电视';

	/// zh: '微波炉'
	String get microwave => '微波炉';

	/// zh: '燃气灶'
	String get gasStove => '燃气灶';

	/// zh: '抽油烟机'
	String get rangeHood => '抽油烟机';

	/// zh: '洗碗机'
	String get dishwasher => '洗碗机';

	/// zh: '烘干机'
	String get dryer => '烘干机';
}

// Path: listingForm
class Translations$listingForm$zh {
	Translations$listingForm$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '新建房源'
	String get newTitle => '新建房源';

	/// zh: '编辑房源'
	String get editTitle => '编辑房源';

	/// zh: '保存'
	String get save => '保存';

	/// zh: '请填写房源名称'
	String get nameRequired => '请填写房源名称';

	/// zh: '保存失败'
	String get saveFailed => '保存失败';

	/// zh: '已填'
	String get filledPrefix => '已填';

	/// zh: '最近用过'
	String get recentValues => '最近用过';

	/// zh: '最近用过的$field：$value'
	String recentValueTooltip({required Object field, required Object value}) => '最近用过的${field}：${value}';

	/// zh: '添加来源'
	String get addSource => '添加来源';

	/// zh: '删除来源'
	String get removeSource => '删除来源';

	/// zh: '添加固定费用'
	String get addExtraFee => '添加固定费用';

	/// zh: '删除固定费用'
	String get removeExtraFee => '删除固定费用';

	/// zh: '添加家电'
	String get addAppliance => '添加家电';

	/// zh: '删除家电'
	String get removeAppliance => '删除家电';

	/// zh: '预设项'
	String get presetAppliances => '预设项';

	/// zh: '请输入正整数'
	String get positiveIntegerInvalid => '请输入正整数';

	/// zh: '添加优点'
	String get addPro => '添加优点';

	/// zh: '删除优点'
	String get removePro => '删除优点';

	/// zh: '添加缺点'
	String get addCon => '添加缺点';

	/// zh: '删除缺点'
	String get removeCon => '删除缺点';

	/// zh: '请输入整数'
	String get integerInvalid => '请输入整数';

	/// zh: '请输入 $min 到 $max 的整数'
	String integerRangeInvalid({required Object min, required Object max}) => '请输入 ${min} 到 ${max} 的整数';

	/// zh: '请输入数字'
	String get numberInvalid => '请输入数字';
}

// Path: listingDetail
class Translations$listingDetail$zh {
	Translations$listingDetail$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '房源详情'
	String get title => '房源详情';

	/// zh: '编辑'
	String get edit => '编辑';

	/// zh: '房源不存在'
	String get notFound => '房源不存在';

	/// zh: '加载失败'
	String get loadFailed => '加载失败';

	/// zh: '月均总成本'
	String get monthlyTotalCost => '月均总成本';

	/// zh: '首月总支出'
	String get firstMonthTotalCost => '首月总支出';

	/// zh: '无法计算'
	String get uncomputable => '无法计算';

	/// zh: '缺'
	String get missingPrefix => '缺';

	/// zh: '未含水电'
	String get utilitiesNotIncluded => '未含水电';

	/// zh: '未命名固定费用'
	String get unnamedExtraFee => '未命名固定费用';
}

// Path: location
class Translations$location$zh {
	Translations$location$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '未定位'
	String get notLocated => '未定位';

	/// zh: '获取位置'
	String get getLocation => '获取位置';

	/// zh: '重新定位'
	String get relocate => '重新定位';

	/// zh: '重试回填地址'
	String get retryGeocode => '重试回填地址';

	/// zh: '未取得地址'
	String get addressMissing => '未取得地址';

	/// zh: '正在定位…'
	String get locating => '正在定位…';

	/// zh: '正在获取地址…'
	String get geocoding => '正在获取地址…';

	/// zh: '定位权限被拒绝或未开启精准定位，请到系统设置开启'
	String get permissionHint => '定位权限被拒绝或未开启精准定位，请到系统设置开启';

	/// zh: '定位不可用或超时，请稍后重试'
	String get unavailableHint => '定位不可用或超时，请稍后重试';

	/// zh: '地址回填失败，请稍后重试'
	String get geocodeFailedHint => '地址回填失败，请稍后重试';

	/// zh: '未配置天地图 Key，地址回填不可用'
	String get keyMissingHint => '未配置天地图 Key，地址回填不可用';

	/// zh: '地址可能不准'
	String get addressMayBeInaccurate => '地址可能不准';

	/// zh: '重新定位'
	String get relocateTitle => '重新定位';

	/// zh: '重新定位会用当前位置覆盖已保存的坐标和地址，确定继续吗？'
	String get relocateMessage => '重新定位会用当前位置覆盖已保存的坐标和地址，确定继续吗？';

	/// zh: '取消'
	String get cancel => '取消';

	/// zh: '确定'
	String get confirm => '确定';
}

// Path: media
class Translations$media$zh {
	Translations$media$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '拍照'
	String get takePhoto => '拍照';

	/// zh: '从相册导入照片'
	String get importPhotos => '从相册导入照片';

	/// zh: '拍摄视频'
	String get recordVideo => '拍摄视频';

	/// zh: '从相册导入视频'
	String get importVideos => '从相册导入视频';

	/// zh: '正在导入…'
	String get importing => '正在导入…';

	/// zh: '导入失败，请重试'
	String get importFailed => '导入失败，请重试';

	/// zh: '未打标签'
	String get untagged => '未打标签';

	/// zh: '设为封面'
	String get setCover => '设为封面';

	/// zh: '取消封面'
	String get unsetCover => '取消封面';

	/// zh: '封面'
	String get cover => '封面';

	/// zh: '删除$kind'
	String deleteTooltip({required Object kind}) => '删除${kind}';

	/// zh: '删除$kind'
	String deleteTitle({required Object kind}) => '删除${kind}';

	/// zh: '删除后无法恢复，这条媒体和它的文件都会被清掉。'
	String get deleteMessage => '删除后无法恢复，这条媒体和它的文件都会被清掉。';

	/// zh: '删除'
	String get deleteConfirm => '删除';

	/// zh: '取消'
	String get deleteCancel => '取消';

	/// zh: '删除失败'
	String get deleteFailed => '删除失败';

	/// zh: '媒体已删除，但它的文件没有清理干净'
	String get filesFailed => '媒体已删除，但它的文件没有清理干净';

	/// zh: '查看$kind'
	String view({required Object kind}) => '查看${kind}';

	/// zh: '无法显示照片'
	String get photoViewFailed => '无法显示照片';

	/// zh: '无法播放视频'
	String get videoPlayFailed => '无法播放视频';

	/// zh: '播放'
	String get play => '播放';

	/// zh: '暂停'
	String get pause => '暂停';
}

// Path: floorPlan
class Translations$floorPlan$zh {
	Translations$floorPlan$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '手绘户型草图'
	String get title => '手绘户型草图';

	/// zh: '手绘草图'
	String get drawSketch => '手绘草图';

	/// zh: '拍摄草图'
	String get takeSketch => '拍摄草图';

	/// zh: '从相册导入草图'
	String get importSketches => '从相册导入草图';

	/// zh: '画笔'
	String get pen => '画笔';

	/// zh: '橡皮'
	String get eraser => '橡皮';

	/// zh: '撤销'
	String get undo => '撤销';

	/// zh: '重做'
	String get redo => '重做';

	/// zh: '插入尺寸文字'
	String get insertText => '插入尺寸文字';

	/// zh: '尺寸文字'
	String get textLabel => '尺寸文字';

	/// zh: '例如 3.6m'
	String get textHint => '例如 3.6m';

	/// zh: '请填写尺寸文字'
	String get textRequired => '请填写尺寸文字';

	/// zh: '点一下画布放置文字'
	String get placeHint => '点一下画布放置文字';

	/// zh: '户型草图画布'
	String get canvasLabel => '户型草图画布';

	/// zh: '保存'
	String get save => '保存';

	/// zh: '正在保存…'
	String get saving => '正在保存…';

	/// zh: '保存失败，请重试'
	String get saveFailed => '保存失败，请重试';

	/// zh: '取消'
	String get cancel => '取消';

	/// zh: '确定'
	String get confirm => '确定';
}

// Path: listingDelete
class Translations$listingDelete$zh {
	Translations$listingDelete$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '删除'
	String get action => '删除';

	/// zh: '删除房源'
	String get title => '删除房源';

	/// zh: '删除后无法恢复，这条房源的全部记录和媒体文件都会被清掉。'
	String get message => '删除后无法恢复，这条房源的全部记录和媒体文件都会被清掉。';

	/// zh: '删除'
	String get confirm => '删除';

	/// zh: '取消'
	String get cancel => '取消';

	/// zh: '删除失败'
	String get failed => '删除失败';

	/// zh: '房源已删除，但它的媒体文件没有清理干净'
	String get filesFailed => '房源已删除，但它的媒体文件没有清理干净';
}

// Path: comparison
class Translations$comparison$zh {
	Translations$comparison$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '对比'
	String get title => '对比';

	/// zh: '对比 ($count)'
	String open({required Object count}) => '对比 (${count})';

	/// zh: '将「$name」加入对比'
	String selectListing({required Object name}) => '将「${name}」加入对比';

	/// zh: '将「$name」移出对比'
	String deselectListing({required Object name}) => '将「${name}」移出对比';

	/// zh: '最多只能对比 4 套房源'
	String get limitReached => '最多只能对比 4 套房源';

	/// zh: '至少选 2 套'
	String get atLeastTwo => '至少选 2 套';

	/// zh: '只看差异'
	String get differencesOnly => '只看差异';

	/// zh: '隐藏全空'
	String get hideAllEmpty => '隐藏全空';

	/// zh: '加载失败'
	String get loadFailed => '加载失败';

	/// zh: '有 $count 张照片'
	String photosCount({required Object count}) => '有 ${count} 张照片';

	/// zh: '有 $count 段视频'
	String videosCount({required Object count}) => '有 ${count} 段视频';

	/// zh: '有 $count 张户型草图'
	String floorPlansCount({required Object count}) => '有 ${count} 张户型草图';
}

// Path: enums
class Translations$enums$zh {
	Translations$enums$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$enums$rentalType$zh rentalType = Translations$enums$rentalType$zh._(_root);
	late final Translations$enums$landlordType$zh landlordType = Translations$enums$landlordType$zh._(_root);
	late final Translations$enums$viewingStatus$zh viewingStatus = Translations$enums$viewingStatus$zh._(_root);
	late final Translations$enums$orientation$zh orientation = Translations$enums$orientation$zh._(_root);
	late final Translations$enums$decorationLevel$zh decorationLevel = Translations$enums$decorationLevel$zh._(_root);
	late final Translations$enums$balcony$zh balcony = Translations$enums$balcony$zh._(_root);
	late final Translations$enums$kitchenType$zh kitchenType = Translations$enums$kitchenType$zh._(_root);
	late final Translations$enums$bathroomType$zh bathroomType = Translations$enums$bathroomType$zh._(_root);
	late final Translations$enums$billingMethod$zh billingMethod = Translations$enums$billingMethod$zh._(_root);
	late final Translations$enums$feePeriod$zh feePeriod = Translations$enums$feePeriod$zh._(_root);
	late final Translations$enums$agencyFeeType$zh agencyFeeType = Translations$enums$agencyFeeType$zh._(_root);
	late final Translations$enums$mediaKind$zh mediaKind = Translations$enums$mediaKind$zh._(_root);
	late final Translations$enums$spaceTag$zh spaceTag = Translations$enums$spaceTag$zh._(_root);
}

// Path: listingsPage.sortOptions
class Translations$listingsPage$sortOptions$zh {
	Translations$listingsPage$sortOptions$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '最近更新'
	String get recentlyUpdated => '最近更新';

	/// zh: '月租'
	String get monthlyRent => '月租';

	/// zh: '综合评分'
	String get overallRating => '综合评分';

	/// zh: '建筑面积'
	String get buildingArea => '建筑面积';

	/// zh: '看房日期'
	String get viewingDate => '看房日期';
}

// Path: enums.rentalType
class Translations$enums$rentalType$zh {
	Translations$enums$rentalType$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '整租'
	String get whole => '整租';

	/// zh: '合租'
	String get shared => '合租';

	/// zh: '开间'
	String get studio => '开间';
}

// Path: enums.landlordType
class Translations$enums$landlordType$zh {
	Translations$enums$landlordType$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '个人房东'
	String get individual => '个人房东';

	/// zh: '二房东'
	String get sublessor => '二房东';

	/// zh: '中介'
	String get agency => '中介';

	/// zh: '公寓品牌'
	String get apartmentBrand => '公寓品牌';
}

// Path: enums.viewingStatus
class Translations$enums$viewingStatus$zh {
	Translations$enums$viewingStatus$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '待看'
	String get toView => '待看';

	/// zh: '已看'
	String get viewed => '已看';

	/// zh: '考虑中'
	String get considering => '考虑中';

	/// zh: '已淘汰'
	String get rejected => '已淘汰';

	/// zh: '已签约'
	String get signed => '已签约';
}

// Path: enums.orientation
class Translations$enums$orientation$zh {
	Translations$enums$orientation$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '东'
	String get east => '东';

	/// zh: '南'
	String get south => '南';

	/// zh: '西'
	String get west => '西';

	/// zh: '北'
	String get north => '北';

	/// zh: '东南'
	String get southeast => '东南';

	/// zh: '东北'
	String get northeast => '东北';

	/// zh: '西南'
	String get southwest => '西南';

	/// zh: '西北'
	String get northwest => '西北';
}

// Path: enums.decorationLevel
class Translations$enums$decorationLevel$zh {
	Translations$enums$decorationLevel$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '毛坯'
	String get bare => '毛坯';

	/// zh: '简装'
	String get simple => '简装';

	/// zh: '精装'
	String get refined => '精装';
}

// Path: enums.balcony
class Translations$enums$balcony$zh {
	Translations$enums$balcony$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '无'
	String get none => '无';

	/// zh: '封闭'
	String get enclosed => '封闭';

	/// zh: '开放'
	String get open => '开放';
}

// Path: enums.kitchenType
class Translations$enums$kitchenType$zh {
	Translations$enums$kitchenType$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '独立'
	String get independent => '独立';

	/// zh: '开放式'
	String get openPlan => '开放式';

	/// zh: '共用'
	String get shared => '共用';

	/// zh: '无'
	String get none => '无';
}

// Path: enums.bathroomType
class Translations$enums$bathroomType$zh {
	Translations$enums$bathroomType$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '独立'
	String get independent => '独立';

	/// zh: '共用'
	String get shared => '共用';

	/// zh: '无'
	String get none => '无';
}

// Path: enums.billingMethod
class Translations$enums$billingMethod$zh {
	Translations$enums$billingMethod$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '民用'
	String get residential => '民用';

	/// zh: '商用'
	String get commercial => '商用';

	/// zh: '包月'
	String get monthlyFlat => '包月';

	/// zh: '按人头'
	String get perPerson => '按人头';

	/// zh: '其他'
	String get other => '其他';
}

// Path: enums.feePeriod
class Translations$enums$feePeriod$zh {
	Translations$enums$feePeriod$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '每月'
	String get monthly => '每月';

	/// zh: '每季'
	String get quarterly => '每季';

	/// zh: '每年'
	String get yearly => '每年';

	/// zh: '一次性'
	String get oneTime => '一次性';
}

// Path: enums.agencyFeeType
class Translations$enums$agencyFeeType$zh {
	Translations$enums$agencyFeeType$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '金额'
	String get amount => '金额';

	/// zh: '比例'
	String get ratio => '比例';
}

// Path: enums.mediaKind
class Translations$enums$mediaKind$zh {
	Translations$enums$mediaKind$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '照片'
	String get photo => '照片';

	/// zh: '视频'
	String get video => '视频';

	/// zh: '户型草图'
	String get floorPlan => '户型草图';
}

// Path: enums.spaceTag
class Translations$enums$spaceTag$zh {
	Translations$enums$spaceTag$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '客厅'
	String get livingRoom => '客厅';

	/// zh: '卧室'
	String get bedroom => '卧室';

	/// zh: '厨房'
	String get kitchen => '厨房';

	/// zh: '卫生间'
	String get bathroom => '卫生间';

	/// zh: '阳台'
	String get balcony => '阳台';

	/// zh: '外观'
	String get exterior => '外观';
}

/// The flat map containing all translations for locale <zh>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app.title' => 'Roost',
			'nav.listings' => '房源',
			'nav.settings' => '设置',
			'common.notFilled' => '未填',
			'common.yes' => '是',
			'common.no' => '否',
			'common.clear' => '清空',
			'listingsPage.title' => '房源',
			'listingsPage.listTab' => '房源列表',
			'listingsPage.groupsTab' => '分组列表',
			'listingsPage.newListing' => '新建房源',
			'listingsPage.empty' => '还没有房源',
			'listingsPage.groupsEmpty' => '还没有分组',
			'listingsPage.ungrouped' => '未分组',
			'listingsPage.noMatchingListings' => '没有符合条件的房源',
			'listingsPage.loadFailed' => '加载失败',
			'listingsPage.search' => '搜索名称或地址',
			'listingsPage.sort' => '排序',
			'listingsPage.sortOptions.recentlyUpdated' => '最近更新',
			'listingsPage.sortOptions.monthlyRent' => '月租',
			'listingsPage.sortOptions.overallRating' => '综合评分',
			'listingsPage.sortOptions.buildingArea' => '建筑面积',
			'listingsPage.sortOptions.viewingDate' => '看房日期',
			'listingsPage.sortSwitchHighToLow' => '切换为从高到低',
			'listingsPage.sortSwitchLowToHigh' => '切换为从低到高',
			'listingsPage.sortSwitchNewestFirst' => '切换为从近到远',
			'listingsPage.sortSwitchOldestFirst' => '切换为从远到近',
			'listingsPage.filters' => '筛选',
			'listingsPage.filtersActive' => ({required Object count}) => '筛选（${count} 项）',
			'listingsPage.minRent' => '最低月租',
			'listingsPage.maxRent' => '最高月租',
			'listingsPage.rentInvalid' => '请输入数字',
			'listingsPage.clearFilters' => '清空筛选',
			'listingsPage.coverOf' => ({required Object name}) => '${name}的封面',
			'groupList.newGroup' => '新建分组',
			'groupList.renameGroup' => '重命名分组',
			'groupList.deleteGroup' => '删除分组',
			'groupList.groupName' => '分组名称',
			'groupList.create' => '创建',
			'groupList.save' => '保存',
			'groupList.cancel' => '取消',
			'groupList.delete' => '删除',
			'groupList.nameRequired' => '请填写分组名称',
			'groupList.nameTaken' => '分组名称已存在',
			'groupList.saveFailed' => '保存失败',
			'groupList.deleteFailed' => '删除失败',
			'groupList.deleteMessage' => '删除后，房源仍会保留，只是不再属于这个分组。',
			'groupList.renameTooltip' => ({required Object name}) => '重命名分组「${name}」',
			'groupList.deleteTooltip' => ({required Object name}) => '删除分组「${name}」',
			'settingsPage.title' => '设置',
			'settingsPage.exportBackup' => '导出备份',
			'settingsPage.exportBackupHint' => '把全部数据和媒体打包成 ZIP，通过系统分享发出',
			'settingsPage.importBackup' => '导入备份',
			'settingsPage.importBackupHint' => '从 ZIP 备份文件恢复数据',
			'settingsPage.exporting' => '正在导出…',
			'settingsPage.importing' => '正在导入…',
			'settingsPage.exportDone' => '备份已生成并分享',
			'settingsPage.exportFailed' => '导出失败，请重试',
			'settingsPage.importFailedTitle' => '无法导入',
			'settingsPage.importFailed' => '导入失败，请重试',
			'settingsPage.importDone' => '导入完成',
			'settingsPage.ok' => '确定',
			'settingsPage.importModeTitle' => '导入备份',
			'settingsPage.importModeMessage' => '选择导入方式：\n整体覆盖：清空现有全部数据，再写入导入包的内容。\n合并：房源和媒体按 ID 覆盖，分组按名称合并。',
			'settingsPage.importModeMerge' => '合并',
			'settingsPage.importModeReplace' => '整体覆盖',
			'settingsPage.cancel' => '取消',
			'settingsPage.mergeConfirmTitle' => '合并导入',
			'settingsPage.mergeConfirmMessage' => ({required Object listings, required Object media}) => '将覆盖 ${listings} 条房源、${media} 条媒体，分组按名称合并。确定继续吗？',
			'settingsPage.mergeConfirm' => '确定',
			'settingsPage.importErrorCorruptedZip' => '无法读取导入文件：ZIP 文件已损坏或格式不正确。',
			'settingsPage.importErrorMissingManifest' => '导入包里缺少备份清单（backup.json），无法导入。',
			'settingsPage.importErrorInvalidManifest' => '备份清单损坏或缺少版本信息，无法导入。',
			'settingsPage.importErrorUnsupportedVersion' => ({required Object version, required Object supported}) => '备份文件版本不兼容：文件版本为 ${version}，当前应用只支持版本 ${supported}。',
			'settingsPage.importErrorInvalidEntryName' => '导入包里有不合法的文件路径，已拒绝导入。',
			'settingsPage.importErrorMissingMedia' => '导入包缺少媒体文件，数据不完整，已拒绝导入。',
			'settingsPage.importErrorInvalidData' => '备份数据格式不正确或内容不完整，已拒绝导入。',
			'sections.overview' => '基础概况与区位',
			'sections.physical' => '房屋物理参数',
			'sections.costs' => '费用与租约条款',
			'sections.inspection' => '室内配置与现场验房',
			'sections.media' => '多媒体与主观决策',
			'fields.name' => '名称',
			'fields.address' => '地址',
			'fields.longitude' => '经度',
			'fields.latitude' => '纬度',
			'fields.nearestDoorDistanceMeters' => '到最近门址的距离',
			'fields.fullAddressText' => '完整地址原文',
			'fields.groups' => '所属分组',
			'fields.rentalType' => '出租类型',
			'fields.landlordType' => '房东类型',
			'fields.viewingStatus' => '看房状态',
			'fields.viewingDate' => '看房日期',
			'fields.landlordName' => '出租方姓名/称呼',
			'fields.landlordPhone' => '出租方电话',
			'fields.landlordWechat' => '出租方微信',
			'fields.landlordContactNote' => '出租方备注',
			'fields.sources' => '房源来源',
			'fields.sourcePlatform' => '平台',
			'fields.sourceLinkOrNote' => '链接或备注',
			'fields.buildingArea' => '建筑面积',
			'fields.layout' => '户型',
			'fields.layoutRooms' => '室',
			'fields.layoutHalls' => '厅',
			'fields.layoutBathrooms' => '卫',
			'fields.floor' => '所在楼层',
			'fields.totalFloors' => '总楼层',
			'fields.hasElevator' => '是否有电梯',
			'fields.orientation' => '主采光朝向',
			'fields.decorationLevel' => '装修程度',
			'fields.balcony' => '阳台',
			'fields.kitchenType' => '厨房',
			'fields.bathroomCount' => '卫生间数量',
			'fields.bathroomType' => '卫生间类型',
			'fields.bathroomWetDrySeparated' => '干湿分离',
			'fields.monthlyRent' => '月租',
			'fields.depositMonths' => '押金月数',
			'fields.paymentCycleMonths' => '付款周期月数',
			'fields.waterBillingMethod' => '水费计费方式',
			'fields.waterUnitPrice' => '水费单价',
			'fields.waterMonthlyEstimate' => '水费月均估算',
			'fields.electricityBillingMethod' => '电费计费方式',
			'fields.electricityUnitPrice' => '电费单价',
			'fields.electricityMonthlyEstimate' => '电费月均估算',
			'fields.extraFees' => '额外固定费用',
			'fields.extraFeeName' => '费用名称',
			'fields.extraFeeAmount' => '金额',
			'fields.extraFeePeriod' => '周期',
			'fields.agencyFeeType' => '中介费类型',
			'fields.agencyFeeValue' => '中介费数值',
			'fields.minLeaseMonths' => '最短起租期',
			'fields.availableFrom' => '可入住日期',
			'fields.appliances' => '家电清单',
			'fields.applianceName' => '家电名称',
			'fields.applianceQuantity' => '数量',
			'fields.daylightDayLevel' => '采光白天等级',
			'fields.daylightDayLux' => '采光白天照度',
			'fields.daylightDayNote' => '采光白天备注',
			'fields.daylightNightLevel' => '采光夜间等级',
			'fields.daylightNightLux' => '采光夜间照度',
			'fields.daylightNightNote' => '采光夜间备注',
			'fields.noiseDayLevel' => '噪音白天等级',
			'fields.noiseDayDb' => '噪音白天分贝',
			'fields.noiseDayNote' => '噪音白天备注',
			'fields.noiseNightLevel' => '噪音夜间等级',
			'fields.noiseNightDb' => '噪音夜间分贝',
			'fields.noiseNightNote' => '噪音夜间备注',
			'fields.hygieneLevel' => '卫生状况等级',
			'fields.hygieneNote' => '卫生状况备注',
			'fields.waterPressureLevel' => '水压等级',
			'fields.waterPressureNote' => '水压备注',
			'fields.drainageLevel' => '排水等级',
			'fields.drainageNote' => '排水备注',
			'fields.media' => '照片与视频',
			'fields.landlordImpression' => '出租方印象',
			'fields.pros' => '优点',
			'fields.prosItem' => '优点条目',
			'fields.cons' => '缺点',
			'fields.consItem' => '缺点条目',
			'fields.overallRating' => '综合评分',
			'units.yuan' => '元',
			'units.month' => '月',
			'units.squareMeter' => '平方米',
			'units.point' => '分',
			'units.room' => '室',
			'units.hall' => '厅',
			'units.bathroom' => '卫',
			'units.floor' => '层',
			'units.lux' => 'lux',
			'units.decibel' => 'dB',
			'units.meter' => '米',
			'appliancePresets.airConditioner' => '空调',
			'appliancePresets.fridge' => '冰箱',
			'appliancePresets.washingMachine' => '洗衣机',
			'appliancePresets.waterHeater' => '热水器',
			'appliancePresets.television' => '电视',
			'appliancePresets.microwave' => '微波炉',
			'appliancePresets.gasStove' => '燃气灶',
			'appliancePresets.rangeHood' => '抽油烟机',
			'appliancePresets.dishwasher' => '洗碗机',
			'appliancePresets.dryer' => '烘干机',
			'listingForm.newTitle' => '新建房源',
			'listingForm.editTitle' => '编辑房源',
			'listingForm.save' => '保存',
			'listingForm.nameRequired' => '请填写房源名称',
			'listingForm.saveFailed' => '保存失败',
			'listingForm.filledPrefix' => '已填',
			'listingForm.recentValues' => '最近用过',
			'listingForm.recentValueTooltip' => ({required Object field, required Object value}) => '最近用过的${field}：${value}',
			'listingForm.addSource' => '添加来源',
			'listingForm.removeSource' => '删除来源',
			'listingForm.addExtraFee' => '添加固定费用',
			'listingForm.removeExtraFee' => '删除固定费用',
			'listingForm.addAppliance' => '添加家电',
			'listingForm.removeAppliance' => '删除家电',
			'listingForm.presetAppliances' => '预设项',
			'listingForm.positiveIntegerInvalid' => '请输入正整数',
			'listingForm.addPro' => '添加优点',
			'listingForm.removePro' => '删除优点',
			'listingForm.addCon' => '添加缺点',
			'listingForm.removeCon' => '删除缺点',
			'listingForm.integerInvalid' => '请输入整数',
			'listingForm.integerRangeInvalid' => ({required Object min, required Object max}) => '请输入 ${min} 到 ${max} 的整数',
			'listingForm.numberInvalid' => '请输入数字',
			'listingDetail.title' => '房源详情',
			'listingDetail.edit' => '编辑',
			'listingDetail.notFound' => '房源不存在',
			'listingDetail.loadFailed' => '加载失败',
			'listingDetail.monthlyTotalCost' => '月均总成本',
			'listingDetail.firstMonthTotalCost' => '首月总支出',
			'listingDetail.uncomputable' => '无法计算',
			'listingDetail.missingPrefix' => '缺',
			'listingDetail.utilitiesNotIncluded' => '未含水电',
			'listingDetail.unnamedExtraFee' => '未命名固定费用',
			'location.notLocated' => '未定位',
			'location.getLocation' => '获取位置',
			'location.relocate' => '重新定位',
			'location.retryGeocode' => '重试回填地址',
			'location.addressMissing' => '未取得地址',
			'location.locating' => '正在定位…',
			'location.geocoding' => '正在获取地址…',
			'location.permissionHint' => '定位权限被拒绝或未开启精准定位，请到系统设置开启',
			'location.unavailableHint' => '定位不可用或超时，请稍后重试',
			'location.geocodeFailedHint' => '地址回填失败，请稍后重试',
			'location.keyMissingHint' => '未配置天地图 Key，地址回填不可用',
			'location.addressMayBeInaccurate' => '地址可能不准',
			'location.relocateTitle' => '重新定位',
			'location.relocateMessage' => '重新定位会用当前位置覆盖已保存的坐标和地址，确定继续吗？',
			'location.cancel' => '取消',
			'location.confirm' => '确定',
			'media.takePhoto' => '拍照',
			'media.importPhotos' => '从相册导入照片',
			'media.recordVideo' => '拍摄视频',
			'media.importVideos' => '从相册导入视频',
			'media.importing' => '正在导入…',
			'media.importFailed' => '导入失败，请重试',
			'media.untagged' => '未打标签',
			'media.setCover' => '设为封面',
			'media.unsetCover' => '取消封面',
			'media.cover' => '封面',
			'media.deleteTooltip' => ({required Object kind}) => '删除${kind}',
			'media.deleteTitle' => ({required Object kind}) => '删除${kind}',
			'media.deleteMessage' => '删除后无法恢复，这条媒体和它的文件都会被清掉。',
			'media.deleteConfirm' => '删除',
			'media.deleteCancel' => '取消',
			'media.deleteFailed' => '删除失败',
			'media.filesFailed' => '媒体已删除，但它的文件没有清理干净',
			'media.view' => ({required Object kind}) => '查看${kind}',
			'media.photoViewFailed' => '无法显示照片',
			'media.videoPlayFailed' => '无法播放视频',
			'media.play' => '播放',
			'media.pause' => '暂停',
			'floorPlan.title' => '手绘户型草图',
			'floorPlan.drawSketch' => '手绘草图',
			'floorPlan.takeSketch' => '拍摄草图',
			'floorPlan.importSketches' => '从相册导入草图',
			'floorPlan.pen' => '画笔',
			'floorPlan.eraser' => '橡皮',
			'floorPlan.undo' => '撤销',
			'floorPlan.redo' => '重做',
			'floorPlan.insertText' => '插入尺寸文字',
			'floorPlan.textLabel' => '尺寸文字',
			'floorPlan.textHint' => '例如 3.6m',
			'floorPlan.textRequired' => '请填写尺寸文字',
			'floorPlan.placeHint' => '点一下画布放置文字',
			'floorPlan.canvasLabel' => '户型草图画布',
			'floorPlan.save' => '保存',
			'floorPlan.saving' => '正在保存…',
			'floorPlan.saveFailed' => '保存失败，请重试',
			'floorPlan.cancel' => '取消',
			'floorPlan.confirm' => '确定',
			'listingDelete.action' => '删除',
			'listingDelete.title' => '删除房源',
			'listingDelete.message' => '删除后无法恢复，这条房源的全部记录和媒体文件都会被清掉。',
			'listingDelete.confirm' => '删除',
			'listingDelete.cancel' => '取消',
			'listingDelete.failed' => '删除失败',
			'listingDelete.filesFailed' => '房源已删除，但它的媒体文件没有清理干净',
			'comparison.title' => '对比',
			'comparison.open' => ({required Object count}) => '对比 (${count})',
			'comparison.selectListing' => ({required Object name}) => '将「${name}」加入对比',
			'comparison.deselectListing' => ({required Object name}) => '将「${name}」移出对比',
			'comparison.limitReached' => '最多只能对比 4 套房源',
			'comparison.atLeastTwo' => '至少选 2 套',
			'comparison.differencesOnly' => '只看差异',
			'comparison.hideAllEmpty' => '隐藏全空',
			'comparison.loadFailed' => '加载失败',
			'comparison.photosCount' => ({required Object count}) => '有 ${count} 张照片',
			'comparison.videosCount' => ({required Object count}) => '有 ${count} 段视频',
			'comparison.floorPlansCount' => ({required Object count}) => '有 ${count} 张户型草图',
			'enums.rentalType.whole' => '整租',
			'enums.rentalType.shared' => '合租',
			'enums.rentalType.studio' => '开间',
			'enums.landlordType.individual' => '个人房东',
			'enums.landlordType.sublessor' => '二房东',
			'enums.landlordType.agency' => '中介',
			'enums.landlordType.apartmentBrand' => '公寓品牌',
			'enums.viewingStatus.toView' => '待看',
			'enums.viewingStatus.viewed' => '已看',
			'enums.viewingStatus.considering' => '考虑中',
			'enums.viewingStatus.rejected' => '已淘汰',
			'enums.viewingStatus.signed' => '已签约',
			'enums.orientation.east' => '东',
			'enums.orientation.south' => '南',
			'enums.orientation.west' => '西',
			'enums.orientation.north' => '北',
			'enums.orientation.southeast' => '东南',
			'enums.orientation.northeast' => '东北',
			'enums.orientation.southwest' => '西南',
			'enums.orientation.northwest' => '西北',
			'enums.decorationLevel.bare' => '毛坯',
			'enums.decorationLevel.simple' => '简装',
			'enums.decorationLevel.refined' => '精装',
			'enums.balcony.none' => '无',
			'enums.balcony.enclosed' => '封闭',
			'enums.balcony.open' => '开放',
			'enums.kitchenType.independent' => '独立',
			'enums.kitchenType.openPlan' => '开放式',
			'enums.kitchenType.shared' => '共用',
			'enums.kitchenType.none' => '无',
			'enums.bathroomType.independent' => '独立',
			'enums.bathroomType.shared' => '共用',
			'enums.bathroomType.none' => '无',
			'enums.billingMethod.residential' => '民用',
			'enums.billingMethod.commercial' => '商用',
			'enums.billingMethod.monthlyFlat' => '包月',
			'enums.billingMethod.perPerson' => '按人头',
			'enums.billingMethod.other' => '其他',
			'enums.feePeriod.monthly' => '每月',
			'enums.feePeriod.quarterly' => '每季',
			'enums.feePeriod.yearly' => '每年',
			'enums.feePeriod.oneTime' => '一次性',
			'enums.agencyFeeType.amount' => '金额',
			'enums.agencyFeeType.ratio' => '比例',
			'enums.mediaKind.photo' => '照片',
			'enums.mediaKind.video' => '视频',
			'enums.mediaKind.floorPlan' => '户型草图',
			'enums.spaceTag.livingRoom' => '客厅',
			'enums.spaceTag.bedroom' => '卧室',
			'enums.spaceTag.kitchen' => '厨房',
			'enums.spaceTag.bathroom' => '卫生间',
			'enums.spaceTag.balcony' => '阳台',
			'enums.spaceTag.exterior' => '外观',
			_ => null,
		};
	}
}

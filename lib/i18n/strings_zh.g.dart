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
	late final Translations$listingsPage$zh listingsPage = Translations$listingsPage$zh._(_root);
	late final Translations$settingsPage$zh settingsPage = Translations$settingsPage$zh._(_root);
	late final Translations$fields$zh fields = Translations$fields$zh._(_root);
	late final Translations$units$zh units = Translations$units$zh._(_root);
	late final Translations$listingForm$zh listingForm = Translations$listingForm$zh._(_root);
	late final Translations$listingCard$zh listingCard = Translations$listingCard$zh._(_root);
	late final Translations$listingDelete$zh listingDelete = Translations$listingDelete$zh._(_root);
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

	/// zh: '加载失败'
	String get loadFailed => '加载失败';
}

// Path: settingsPage
class Translations$settingsPage$zh {
	Translations$settingsPage$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '设置'
	String get title => '设置';
}

// Path: fields
class Translations$fields$zh {
	Translations$fields$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '名称'
	String get name => '名称';

	/// zh: '看房状态'
	String get viewingStatus => '看房状态';

	/// zh: '月租'
	String get monthlyRent => '月租';

	/// zh: '户型'
	String get layout => '户型';

	/// zh: '建筑面积'
	String get buildingArea => '建筑面积';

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
}

// Path: listingForm
class Translations$listingForm$zh {
	Translations$listingForm$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '新建房源'
	String get newTitle => '新建房源';

	/// zh: '保存'
	String get save => '保存';

	/// zh: '请填写房源名称'
	String get nameRequired => '请填写房源名称';

	/// zh: '保存失败'
	String get saveFailed => '保存失败';
}

// Path: listingCard
class Translations$listingCard$zh {
	Translations$listingCard$zh._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// zh: '未填'
	String get notFilled => '未填';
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
			'listingsPage.title' => '房源',
			'listingsPage.listTab' => '房源列表',
			'listingsPage.groupsTab' => '分组列表',
			'listingsPage.newListing' => '新建房源',
			'listingsPage.empty' => '还没有房源',
			'listingsPage.groupsEmpty' => '还没有分组',
			'listingsPage.loadFailed' => '加载失败',
			'settingsPage.title' => '设置',
			'fields.name' => '名称',
			'fields.viewingStatus' => '看房状态',
			'fields.monthlyRent' => '月租',
			'fields.layout' => '户型',
			'fields.buildingArea' => '建筑面积',
			'fields.overallRating' => '综合评分',
			'units.yuan' => '元',
			'units.squareMeter' => '平方米',
			'units.point' => '分',
			'units.room' => '室',
			'units.hall' => '厅',
			'units.bathroom' => '卫',
			'listingForm.newTitle' => '新建房源',
			'listingForm.save' => '保存',
			'listingForm.nameRequired' => '请填写房源名称',
			'listingForm.saveFailed' => '保存失败',
			'listingCard.notFilled' => '未填',
			'listingDelete.action' => '删除',
			'listingDelete.title' => '删除房源',
			'listingDelete.message' => '删除后无法恢复，这条房源的全部记录和媒体文件都会被清掉。',
			'listingDelete.confirm' => '删除',
			'listingDelete.cancel' => '取消',
			'listingDelete.failed' => '删除失败',
			'listingDelete.filesFailed' => '房源已删除，但它的媒体文件没有清理干净',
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

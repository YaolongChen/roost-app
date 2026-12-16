import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/ui/listing_card.dart';

import '../support/roost_app_harness.dart';

/// 界面里的文件清理是真实 I/O：widget 测试的 fake async 里等不到它，
/// 要交替给真实事件循环一点时间、再 pump 冲掉 fake async 里的回调，直到文件都不在了。
Future<void> pumpUntilFilesDisappear(WidgetTester tester, List<File> files) async {
  for (var i = 0; i < 100 && files.any((file) => file.existsSync()); i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('删除前弹确认，取消后房源还在列表里', (tester) async {
    final app = await pumpRoostApp(tester);
    await tester.runAsync(
      () => ListingRepository(
        app.database,
      ).saveListing(ListingDraft(name: '阳光里两居')),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('删除'));
    await tester.pumpAndSettle();

    expect(find.text('删除房源'), findsOneWidget);

    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();

    expect(find.text('阳光里两居'), findsOneWidget);
  });

  testWidgets('确认删除后，房源从列表消失，它的子记录和媒体文件都被清掉', (tester) async {
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);

    File mediaFile(String relativePath) =>
        File('${app.mediaDirectory.path}/$relativePath')
          ..createSync(recursive: true);

    final photo = mediaFile('media/1/living.jpg');
    final video = mediaFile('media/1/tour.mp4');
    final thumbnail = mediaFile('media/1/tour_thumb.jpg');
    final otherPhoto = mediaFile('media/2/other.jpg');

    final deletedId = (await tester.runAsync(
      () => repository.saveListing(
        ListingDraft(
          name: '要删掉的房源',
          pros: ['采光好'],
          cons: ['夜间噪音大'],
          extraFees: [ExtraFeeDraft(name: '物业费', amount: 180)],
          sources: [ListingSourceDraft(platform: '贝壳')],
          appliances: [ApplianceDraft(name: '空调')],
          media: [
            MediaDraft(
              kind: MediaKind.photo,
              relativePath: 'media/1/living.jpg',
            ),
            MediaDraft(
              kind: MediaKind.video,
              relativePath: 'media/1/tour.mp4',
              thumbnailRelativePath: 'media/1/tour_thumb.jpg',
            ),
          ],
        ),
      ),
    ))!;
    await tester.runAsync(
      () => repository.saveListing(
        ListingDraft(
          name: '别的房源',
          media: [
            MediaDraft(
              kind: MediaKind.photo,
              relativePath: 'media/2/other.jpg',
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    final card = find.ancestor(
      of: find.text('要删掉的房源'),
      matching: find.byType(ListingCard),
    );
    await tester.tap(
      find.descendant(of: card, matching: find.byIcon(Icons.more_vert)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('删除'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('删除'));
    await pumpUntilFilesDisappear(tester, [photo, video, thumbnail]);

    expect(find.text('要删掉的房源'), findsNothing);
    expect(find.text('别的房源'), findsOneWidget);

    final leftovers = (await tester.runAsync(() async {
      return (
        listing: await repository.getListing(deletedId),
        pros: await app.database.select(app.database.listingPros).get(),
        cons: await app.database.select(app.database.listingCons).get(),
        extraFees: await app.database.select(app.database.listingExtraFees).get(),
        sources: await app.database.select(app.database.listingSources).get(),
        appliances: await app.database
            .select(app.database.listingAppliances)
            .get(),
        media: await app.database.select(app.database.mediaItems).get(),
      );
    }))!;
    expect(leftovers.listing, isNull);
    expect(leftovers.pros, isEmpty);
    expect(leftovers.cons, isEmpty);
    expect(leftovers.extraFees, isEmpty);
    expect(leftovers.sources, isEmpty);
    expect(leftovers.appliances, isEmpty);
    expect(leftovers.media, hasLength(1));
    expect(photo.existsSync(), isFalse);
    expect(video.existsSync(), isFalse);
    expect(thumbnail.existsSync(), isFalse);
    expect(otherPhoto.existsSync(), isTrue);
  });
}

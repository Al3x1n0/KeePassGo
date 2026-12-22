import 'package:document_access/document_access.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepass_mobile/app/theme.dart';
import 'package:keepass_mobile/l10n/app_localizations.dart';
import 'package:keepass_mobile/shared/storage/file_storage.dart';
import 'package:keepass_mobile/shared/ui/master_key_form.dart';
import 'package:material_ui/material_ui.dart';

class _Picker extends FilePickerService {
  final calls = <({bool imagesOnly, DocumentExtension? extension})>[];
  Object? errorToThrow;
  PickedFile? nextPick;

  @override
  Future<PickedFile?> pick({
    bool imagesOnly = false,
    DocumentExtension? extension,
  }) async {
    calls.add((imagesOnly: imagesOnly, extension: extension));
    if (errorToThrow case final error?) throw error;
    return nextPick;
  }
}

Future<_Picker> _pumpForm(
  WidgetTester tester, {
  Locale locale = const Locale('it'),
}) async {
  final picker = _Picker();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [filePickerServiceProvider.overrideWithValue(picker)],
      child: MaterialApp(
        locale: locale,
        localizationsDelegates: [
          ...GlobalMaterialLocalizations.delegates,
          ...AppLocalizations.localizationsDelegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        theme: buildLightTheme(),
        home: Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.l),
            child: MasterKeyForm(
              enabled: true,
              submitLabel: 'Salva',
              onSubmit: (_, _) {},
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return picker;
}

void main() {
  final l10n = lookupAppLocalizations(const Locale('it'));

  testWidgets(
    'file chiave con estensione errata: richiede categoria key e mostra messaggio dedicato',
    (tester) async {
      // given
      final picker = await _pumpForm(tester);
      picker.errorToThrow = const FileExtensionMismatchException();

      // when
      await tester.tap(find.text(l10n.unlockChooseKeyFile));
      await tester.pumpAndSettle();

      // then
      expect(picker.calls, [
        (imagesOnly: false, extension: DocumentExtension.key),
      ]);
      expect(find.text(l10n.errorKeyFileExtensionMismatch), findsOneWidget);
      expect(find.text(l10n.unlockNoKeyFile), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'file chiave valido: richiede categoria key e aggiorna il nome mostrato',
    (tester) async {
      // given
      final picker = await _pumpForm(tester);
      picker.nextPick = const PickedFile(
        ref: FileRef(uri: 'content://docs/secret.key', name: 'secret.key'),
      );

      // when
      await tester.tap(find.text(l10n.unlockChooseKeyFile));
      await tester.pumpAndSettle();

      // then
      expect(picker.calls, [
        (imagesOnly: false, extension: DocumentExtension.key),
      ]);
      expect(find.text('secret.key'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'file chiave .keyx valido: richiede categoria key e aggiorna il nome mostrato',
    (tester) async {
      // given
      final picker = await _pumpForm(tester);
      picker.nextPick = const PickedFile(
        ref: FileRef(uri: 'content://docs/secret.keyx', name: 'secret.keyx'),
      );

      // when
      await tester.tap(find.text(l10n.unlockChooseKeyFile));
      await tester.pumpAndSettle();

      // then
      expect(picker.calls, [
        (imagesOnly: false, extension: DocumentExtension.key),
      ]);
      expect(find.text('secret.keyx'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

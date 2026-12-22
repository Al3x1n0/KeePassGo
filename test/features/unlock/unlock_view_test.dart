import 'dart:typed_data';

import 'package:document_access/document_access.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:keepass_mobile/app/routes.dart';
import 'package:keepass_mobile/app/theme.dart';
import 'package:keepass_mobile/features/unlock/unlock_view.dart';
import 'package:keepass_mobile/features/unlock/unlock_view_model.dart';
import 'package:keepass_mobile/l10n/app_localizations.dart';
import 'package:keepass_mobile/shared/security/device_security.dart';
import 'package:keepass_mobile/shared/storage/file_storage.dart';
import 'package:keepass_mobile/shared/storage/preferences.dart';
import 'package:keepass_mobile/shared/storage/remote_cache.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/fake_app_security.dart';
import '../../helpers/fake_secure_storage.dart';

const _missingDatabase = FileRef(
  uri: 'content://docs/missing.kdbx',
  name: 'missing.kdbx',
);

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

class _MissingDatabaseStorage extends FileStorage {
  @override
  Future<Uint8List?> readDatabaseRecovery(FileRef ref) async => null;

  @override
  Future<StoredFile> read(FileRef ref) async =>
      throw const FileUnavailableException();

  @override
  Future<void> release(FileRef ref) async {}
}

Future<_Picker> _pumpUnlock(
  WidgetTester tester, {
  Locale locale = const Locale('it'),
}) async {
  FakeSecureStorage.install();
  SharedPreferences.setMockInitialValues({});
  final prefs = (await tester.runAsync(SharedPreferences.getInstance))!;
  final picker = _Picker();
  final storage = _MissingDatabaseStorage();
  final router = GoRouter(
    initialLocation: AppRoutes.unlock,
    routes: [
      GoRoute(
        path: AppRoutes.unlock,
        builder: (_, state) => UnlockView(
          args:
              state.extra as UnlockArgs? ??
              const UnlockArgs(database: PickedFile(ref: _missingDatabase)),
        ),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        appSecurityProvider.overrideWithValue(FakeAppSecurity()),
        filePickerServiceProvider.overrideWithValue(picker),
        fileStorageProvider.overrideWithValue(storage),
        databaseFileStorageProvider.overrideWithValue(storage),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        locale: locale,
        localizationsDelegates: [
          ...GlobalMaterialLocalizations.delegates,
          ...AppLocalizations.localizationsDelegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        theme: buildLightTheme(),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return picker;
}

void main() {
  final l10n = lookupAppLocalizations(const Locale('it'));

  testWidgets(
    'scelta file chiave con estensione errata passa categoria key e mostra messaggio dedicato',
    (tester) async {
      // given
      final picker = await _pumpUnlock(tester);
      picker.errorToThrow = const FileExtensionMismatchException();

      // when
      final chooseKey = find.text(l10n.unlockChooseKeyFile);
      await tester.ensureVisible(chooseKey);
      await tester.tap(chooseKey);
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
    'recupero database con estensione errata passa .kdbx e mostra messaggio dedicato',
    (tester) async {
      // given
      final picker = await _pumpUnlock(tester);
      await tester.enterText(find.byType(TextField), 'segreto');
      final unlockButton = find.text(l10n.unlockButton);
      await tester.ensureVisible(unlockButton);
      await tester.tap(unlockButton);
      await tester.pumpAndSettle();
      final chooseAgain = find.text(l10n.unlockChooseAgain);
      expect(chooseAgain, findsOneWidget);

      // when
      picker.errorToThrow = const FileExtensionMismatchException();
      await tester.ensureVisible(chooseAgain);
      await tester.tap(chooseAgain);
      await tester.pumpAndSettle();

      // then
      expect(picker.calls, [
        (imagesOnly: false, extension: DocumentExtension.kdbx),
      ]);
      expect(find.text(l10n.errorDatabaseExtensionMismatch), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

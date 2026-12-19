import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepass_mobile/features/password_generator/generator_view_model.dart';
import 'package:keepass_mobile/features/password_generator/password_generator.dart';
import 'package:keepass_mobile/features/password_generator/pending_generated_password.dart';
import 'package:keepass_mobile/shared/database/database_session.dart';
import 'package:keepass_mobile/shared/settings/app_settings.dart';
import 'package:keepass_mobile/shared/storage/file_storage.dart';
import 'package:keepass_mobile/shared/storage/preferences.dart';

import '../../helpers/test_database.dart';

void main() {
  test('cambio database prima della custodia iniziale: nessuna password trasferita', () async {
    final container = await newTestContainer();
    final sessions = container.read(databaseSessionProvider.notifier);
    sessions.open(
      DatabaseSession(
        file: const FileRef(uri: 'file:///primo.kdbx', name: 'primo.kdbx'),
        database: newTestDatabase(),
      ),
    );
    container.listen(tabGeneratorViewModelProvider, (_, _) {});
    final first = container.read(tabGeneratorViewModelProvider).value;

    sessions.open(
      DatabaseSession(
        file: const FileRef(uri: 'file:///secondo.kdbx', name: 'secondo.kdbx'),
        database: newTestDatabase(),
      ),
    );
    await Future<void>.delayed(Duration.zero);

    final pending = container.read(pendingGeneratedPasswordProvider);
    expect(pending?.protectedValue.text, isNot(first));
    expect(container.read(tabGeneratorViewModelProvider).value, isNot(first));
  });

  test('opzioni predefinite di Keepass2Android senza preferenze', () async {
    final container = await newTestContainer();
    final state = container.read(generatorViewModelProvider);
    expect(state.options, defaultGeneratorOptions);
    expect(state.value, hasLength(12));
  });

  test(
    'nuova apertura: 12 caratteri anche dopo una lunghezza precedente diversa',
    () async {
      final container = await newTestContainer();
      await container
          .read(sharedPreferencesProvider)
          .setString(
            GeneratorViewModel.storageKey,
            jsonEncode(
              defaultGeneratorOptions
                  .copyWith(
                    charset: defaultGeneratorOptions.charset.copyWith(
                      length: 32,
                    ),
                  )
                  .toJson(),
            ),
          );
      final initial = container.read(generatorViewModelProvider);
      expect(initial.options.charset.length, 12);
      expect(initial.value, hasLength(12));
    },
  );

  test('profilo applicato, valore rigenerato e opzioni ricordate', () async {
    final container = await newTestContainer();
    container.listen(generatorViewModelProvider, (_, _) {});
    final viewModel = container.read(generatorViewModelProvider.notifier);

    viewModel.applyProfile('Passphrase7');
    final first = container.read(generatorViewModelProvider);
    final firstValue = first.value;
    expect(first.value.split(' '), hasLength(7));
    expect(matchingProfile(first.options), 'Passphrase7');

    viewModel.regenerate();
    expect(container.read(generatorViewModelProvider).value, isNot(firstValue));

    final saved = container
        .read(sharedPreferencesProvider)
        .getString(GeneratorViewModel.storageKey);
    expect(
      GeneratorOptions.fromJson(jsonDecode(saved!) as Map<String, Object?>),
      generatorProfiles['Passphrase7'],
    );
    // Il valore generato non viene mai salvato.
    expect(saved.contains(firstValue), isFalse);
  });

  test('minimo e caratteri obbligatori conservati nelle ultime opzioni e nei profili', () async {
    final container = await newTestContainer();
    container.listen(generatorViewModelProvider, (_, _) {});
    final viewModel = container.read(generatorViewModelProvider.notifier);
    viewModel.update(
      const GeneratorOptions(
        charset: CharsetOptions(
          length: 1,
          groups: {CharGroup.digits, CharGroup.lowerCase},
          requiredCharacters: '!?!?',
        ),
      ),
    );
    final options = container.read(generatorViewModelProvider).options;
    expect(options.charset.length, 4);
    expect(options.charset.requiredCharacters, '!?');
    expect(container.read(generatorViewModelProvider).value, hasLength(4));
    expect(viewModel.saveProfile('Synthetic required characters'), isTrue);
    viewModel.applyProfile('Simple12');
    viewModel.applyProfile('Synthetic required characters');
    expect(container.read(generatorViewModelProvider).options, options);
    container.invalidate(generatorViewModelProvider);
    final restored = container.read(generatorViewModelProvider);
    expect(
      restored.options,
      options.copyWith(charset: options.charset.copyWith(length: 12)),
    );
    expect(restored.customProfiles['Synthetic required characters'], options);
    expect(restored.value, contains('!'));
    expect(restored.value, contains('?'));
  });

  test('opzioni non valide: nessun valore', () async {
    final container = await newTestContainer();
    container.listen(generatorViewModelProvider, (_, _) {});
    container
        .read(generatorViewModelProvider.notifier)
        .update(const GeneratorOptions());
    final state = container.read(generatorViewModelProvider);
    expect(state.isValid, isFalse);
    expect(state.value, isEmpty);
  });

  test(
    'profili dell\'utente: salvati, riapplicati, ricordati e rimossi',
    () async {
      final container = await newTestContainer();
      container.listen(generatorViewModelProvider, (_, _) {});
      final viewModel = container.read(generatorViewModelProvider.notifier);
      viewModel.applyProfile('Passphrase7');
      viewModel.update(
        container
            .read(generatorViewModelProvider)
            .options
            .copyWith(passphrase: const PassphraseOptions(wordCount: 4)),
      );
      final mine = container.read(generatorViewModelProvider).options;

      expect(viewModel.saveProfile(' Mio '), isTrue);
      viewModel.applyProfile('Simple12');
      viewModel.applyProfile('Mio');

      expect(container.read(generatorViewModelProvider).options, mine);
      expect(
        matchingProfile(
          mine,
          custom: container.read(generatorViewModelProvider).customProfiles,
        ),
        'Mio',
      );
      // Riletti dalle preferenze da un generatore nuovo.
      container.invalidate(generatorViewModelProvider);
      expect(
        container.read(generatorViewModelProvider).customProfiles['Mio'],
        mine,
      );

      viewModel.removeProfile('Mio');
      expect(
        container.read(generatorViewModelProvider.notifier).saveProfile(''),
        isFalse,
      );
      container.read(generatorViewModelProvider.notifier).removeProfile('Mio');
      expect(
        container.read(generatorViewModelProvider).customProfiles,
        isEmpty,
      );
    },
  );

  test('profilo dell\'utente uguale a un predefinito: ha la precedenza', () {
    final same = generatorProfiles['Passphrase5Plus']!;

    expect(matchingProfile(same), 'Passphrase5Plus');
    expect(matchingProfile(same, custom: {'Mio': same}), 'Mio');
  });

  test('nome di un profilo predefinito: rifiutato', () async {
    final container = await newTestContainer();
    container.listen(generatorViewModelProvider, (_, _) {});

    final saved = container
        .read(generatorViewModelProvider.notifier)
        .saveProfile('Simple12');

    expect(saved, isFalse);
    expect(container.read(generatorViewModelProvider).customProfiles, isEmpty);
  });

  test(
    'limite massimo dalle impostazioni: genera, salva profilo e ridimensiona se abbassato',
    () async {
      // given
      final container = await newTestContainer();
      container.listen(generatorViewModelProvider, (_, _) {});
      final settings = container.read(appSettingsProvider.notifier);
      await settings.update(
        container.read(appSettingsProvider).copyWith(generatorMaxLength: 500),
      );
      final viewModel = container.read(generatorViewModelProvider.notifier);
      // when
      viewModel.update(
        defaultGeneratorOptions.copyWith(
          charset: defaultGeneratorOptions.charset.copyWith(length: 500),
        ),
      );
      // then
      expect(container.read(generatorViewModelProvider).value, hasLength(500));
      expect(viewModel.saveProfile('Lunga500'), isTrue);
      // riapertura: torna a 12 ma il profilo conserva 500
      container.invalidate(generatorViewModelProvider);
      expect(container.read(generatorViewModelProvider).value, hasLength(12));
      expect(
        container
            .read(generatorViewModelProvider)
            .customProfiles['Lunga500']
            ?.charset
            .length,
        500,
      );
      // abbassare il limite riduce il valore attivo
      container
          .read(generatorViewModelProvider.notifier)
          .applyProfile('Lunga500');
      expect(container.read(generatorViewModelProvider).value, hasLength(500));
      await settings.update(
        container.read(appSettingsProvider).copyWith(generatorMaxLength: 64),
      );
      expect(container.read(generatorViewModelProvider).value, hasLength(64));
    },
  );

  test(
    'limite massimo parole dalle impostazioni: genera, rispetta il combinato e ridimensiona se abbassato',
    () async {
      // given
      final container = await newTestContainer();
      container.listen(generatorViewModelProvider, (_, _) {});
      final settings = container.read(appSettingsProvider.notifier);
      await settings.update(
        container.read(appSettingsProvider).copyWith(
          generatorMaxLength: 65536,
          generatorMaxWords: 3855,
        ),
      );
      final viewModel = container.read(generatorViewModelProvider.notifier);
      // when: passphrase pura con 200 parole
      viewModel.update(
        const GeneratorOptions(
          passphrase: PassphraseOptions(wordCount: 200, separator: '-'),
        ),
      );
      // then
      expect(
        container.read(generatorViewModelProvider).options.passphrase.wordCount,
        200,
      );
      expect(
        container.read(generatorViewModelProvider).value.split('-'),
        hasLength(200),
      );
      // when: combinata che eccede 65536 nel caso peggiore
      viewModel.update(
        const GeneratorOptions(
          charset: CharsetOptions(
            length: 65536,
            groups: {CharGroup.upperCase, CharGroup.lowerCase, CharGroup.digits},
          ),
          passphrase: PassphraseOptions(wordCount: 3855, separator: '--------'),
        ),
      );
      final combined = container.read(generatorViewModelProvider).options;
      expect(combined.passphrase.wordCount, 3854);
      expect(combined.charset.length, 18);
      expect(combined.worstCaseLength, 65536);
      // when: abbassa il limite parole
      await settings.update(
        container.read(appSettingsProvider).copyWith(generatorMaxWords: 64),
      );
      expect(
        container.read(generatorViewModelProvider).options.passphrase.wordCount,
        64,
      );
    },
  );
}

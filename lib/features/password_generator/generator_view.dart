import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/ui/app_dialog.dart';
import '../../shared/ui/expandable_section.dart';
import '../../app/theme.dart';
import '../../app/database_navigation_shell.dart';
import '../../app/routes.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/database/database_errors.dart';
import '../../shared/database/database_session.dart';
import '../../shared/settings/app_settings.dart';
import '../../shared/ui/app_snack_bar.dart';
import '../../shared/ui/group_destination_sheet.dart';
import '../../shared/ui/selection_sheet.dart';
import '../entry_edit/entry_edit_view_model.dart';
import 'generator_view_model.dart';
import 'password_generator.dart';

/// Generatore di password e passphrase (GeneratePasswordActivity di
/// Keepass2Android). "Usa" chiude la schermata restituendo il valore.
class GeneratorView extends ConsumerStatefulWidget {
  const GeneratorView({super.key, this.showDatabaseNavigation = false});

  final bool showDatabaseNavigation;

  /// Chiave del testo con il valore generato (per i test).
  static const valueKey = ValueKey('generator-value');

  @override
  ConsumerState<GeneratorView> createState() => _GeneratorViewState();
}

enum _GeneratorMode { password, passphrase, combined }

class _GeneratorViewState extends ConsumerState<GeneratorView> {
  late final TextEditingController _separator;
  late final TextEditingController _required;
  late CharsetOptions _lastCharset;
  late PassphraseOptions _lastPassphrase;

  @override
  void initState() {
    super.initState();
    _separator = TextEditingController();
    _required = TextEditingController();
    _remember(ref.read(_provider).options);
  }

  void _remember(GeneratorOptions options) {
    _lastCharset = options.charset.copyWith(
      length: options.charset.isEnabled ? options.charset.length : 12,
      groups:
          options.charset.groups.isEmpty &&
              options.charset.distinctRequiredCharacters.isEmpty
          ? defaultGeneratorOptions.charset.groups
          : options.charset.groups,
    );
    _lastPassphrase = options.passphrase.copyWith(
      wordCount: options.passphrase.isEnabled
          ? options.passphrase.wordCount
          : 7,
    );
    _separator.text = options.passphrase.separator;
    _required.text = options.charset.requiredCharacters;
  }

  void _syncText(TextEditingController controller, String text) {
    if (controller.text != text && controller.value.composing.isCollapsed) {
      controller.value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    }
  }

  _GeneratorMode _mode(GeneratorOptions options) => options.charset.isEnabled
      ? (options.passphrase.isEnabled
            ? _GeneratorMode.combined
            : _GeneratorMode.password)
      : _GeneratorMode.passphrase;

  void _changeMode(_GeneratorMode mode) {
    _separator.text = _lastPassphrase.separator;
    _required.text = _lastCharset.requiredCharacters;
    _viewModel.update(
      GeneratorOptions(
        charset: _lastCharset.copyWith(
          length: mode == _GeneratorMode.passphrase ? 0 : _lastCharset.length,
        ),
        passphrase: _lastPassphrase.copyWith(
          wordCount: mode == _GeneratorMode.password
              ? 0
              : _lastPassphrase.wordCount,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _separator.dispose();
    _required.dispose();
    super.dispose();
  }

  NotifierProvider<GeneratorViewModel, GeneratorState> get _provider =>
      widget.showDatabaseNavigation
      ? tabGeneratorViewModelProvider
      : generatorViewModelProvider;

  GeneratorViewModel get _viewModel => ref.read(_provider.notifier);

  GeneratorOptions get _options => ref.read(_provider).options;

  Future<void> _copy() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final timeout = await _viewModel.copy();
      if (!mounted || timeout == null) return;
      messenger.showAppSnackBar(
        SnackBar(content: Text(l10n.entryCopied(timeout.inSeconds))),
      );
    } on Object catch (error) {
      if (!mounted) return;
      messenger.showAppSnackBar(
        SnackBar(content: Text(describeDatabaseError(l10n, error))),
      );
    }
  }

  Future<void> _saveAsEntry() async {
    final file = ref.read(databaseSessionProvider)?.file;
    if (file == null || !ref.read(_provider).isValid) return;
    final groupId = await showGroupDestinationSheet(
      context,
      const [],
      creatingEntry: true,
    );
    if (!mounted ||
        groupId == null ||
        ref.read(databaseSessionProvider)?.file != file) {
      return;
    }
    context.push(
      AppRoutes.newEntry(groupId),
      extra: EntryCreationSource.generator,
    );
  }

  void _updateCharset(CharsetOptions charset) {
    if (charset.groups.isEmpty && charset.distinctRequiredCharacters.isEmpty) {
      charset = charset.copyWith(
        groups: defaultGeneratorOptions.charset.groups,
      );
    }
    // In Combinata non sovrascrive mai la lunghezza scelta nella scheda Password.
    final keepLastLength =
        _mode(_options) == _GeneratorMode.combined || !charset.isEnabled;
    _lastCharset = charset.copyWith(
      length: keepLastLength ? _lastCharset.length : charset.length,
    );
    _viewModel.update(_options.copyWith(charset: charset));
  }

  void _updatePassphrase(PassphraseOptions passphrase) {
    // In Combinata non sovrascrive mai il numero di parole scelto in Passphrase.
    final keepLastCount =
        _mode(_options) == _GeneratorMode.combined || !passphrase.isEnabled;
    _lastPassphrase = passphrase.copyWith(
      wordCount: keepLastCount ? _lastPassphrase.wordCount : passphrase.wordCount,
    );
    _viewModel.update(_options.copyWith(passphrase: passphrase));
  }

  void _toggleGroup(CharGroup group, bool selected) {
    final groups = {..._options.charset.groups};
    selected ? groups.add(group) : groups.remove(group);
    if (groups.isEmpty && _options.charset.distinctRequiredCharacters.isEmpty) {
      return;
    }
    _updateCharset(_options.charset.copyWith(groups: groups));
  }

  /// Chiede il nome e salva le opzioni correnti come profilo.
  Future<void> _saveProfile() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final name = await showDialog<String>(
      context: context,
      builder: (_) => const _ProfileNameDialog(),
    );
    if (name == null || !mounted) return;
    if (!_viewModel.saveProfile(name)) {
      messenger.showAppSnackBar(
        SnackBar(content: Text(l10n.generatorProfileReserved)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(_provider.select((state) => state.options), (_, next) {
      _syncText(_required, next.charset.requiredCharacters);
      _syncText(_separator, next.passphrase.separator);
    });
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(_provider);
    final maxGeneratedLength = ref.watch(
      appSettingsProvider.select((settings) => settings.generatorMaxLength),
    );
    final maxGeneratedWords = ref.watch(
      appSettingsProvider.select((settings) => settings.generatorMaxWords),
    );
    final maxWordCount = state.options.maxWordsFor(maxWords: maxGeneratedWords);
    final maxCharsetLength = state.options.maxCharsetLengthFor(
      maxLength: maxGeneratedLength,
    );
    final charset = state.options.charset;
    final passphrase = state.options.passphrase;
    final profile = matchingProfile(
      state.options,
      custom: state.customProfiles,
    );

    return Scaffold(
      extendBody: widget.showDatabaseNavigation,
      appBar: AppBar(
        automaticallyImplyLeading: !widget.showDatabaseNavigation,
        title: Text(l10n.generatorTitle),
        actions: [
          if (widget.showDatabaseNavigation)
            IconButton(
              tooltip: l10n.generatorSaveAsEntry,
              icon: const Icon(Icons.save_outlined),
              onPressed: state.isValid ? _saveAsEntry : null,
            )
          else
            TextButton(
              onPressed: state.isValid ? () => context.pop(state.value) : null,
              child: Text(l10n.generatorUse),
            ),
        ],
      ),
      bottomNavigationBar: widget.showDatabaseNavigation
          ? DatabaseNavigationShell.bottomBar(context, generatorSelected: true)
          : null,
      body: Builder(
        builder: (context) => ListView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.m + MediaQuery.paddingOf(context).left,
            AppSpacing.m,
            AppSpacing.m + MediaQuery.paddingOf(context).right,
            AppSpacing.m + MediaQuery.paddingOf(context).bottom,
          ),
          children: [
            Row(
              children: [
                IconButton(
                  tooltip: l10n.generatorSaveProfile,
                  onPressed: state.isValid ? _saveProfile : null,
                  icon: const Icon(Icons.bookmark_add_outlined),
                ),
                Expanded(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s,
                    ),
                    title: Text(l10n.generatorProfile),
                    subtitle: Text(profile ?? l10n.generatorProfileCustom),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () async {
                      final name = await showListSheet<String>(
                        context: context,
                        title: l10n.generatorProfile,
                        buildItems: (context) => [
                          for (final name in [
                            ...generatorProfiles.keys,
                            ...state.customProfiles.keys,
                          ])
                            ListTile(
                              title: Text(name),
                              subtitle: generatorProfiles.containsKey(name)
                                  ? Text(_profileDescription(l10n, name))
                                  : null,
                              selected: profile == name,
                              onTap: () => Navigator.of(context).pop(name),
                            ),
                        ],
                      );
                      if (!mounted || name == null || name.isEmpty) return;
                      _viewModel.applyProfile(name);
                      _remember(_options);
                    },
                  ),
                ),
                if (state.customProfiles.containsKey(profile))
                  IconButton(
                    tooltip: l10n.generatorRemoveProfile,
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _viewModel.removeProfile(profile ?? ''),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.m),
            SegmentedButton<_GeneratorMode>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: _GeneratorMode.password,
                  label: Text(l10n.entryPassword),
                ),
                ButtonSegment(
                  value: _GeneratorMode.passphrase,
                  label: Text(l10n.generatorPassphrase),
                ),
                ButtonSegment(
                  value: _GeneratorMode.combined,
                  label: Text(l10n.generatorCombined),
                ),
              ],
              selected: {_mode(state.options)},
              onSelectionChanged: (selection) => _changeMode(selection.single),
            ),
            const SizedBox(height: AppSpacing.m),
            Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.m,
                  AppSpacing.s,
                  AppSpacing.s,
                  AppSpacing.m,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (widget.showDatabaseNavigation)
                          IconButton(
                            tooltip: l10n.entryCopy(l10n.entryPassword),
                            icon: const Icon(Icons.content_copy_outlined),
                            onPressed: state.isValid ? _copy : null,
                          ),
                        IconButton(
                          tooltip: l10n.generatorRegenerate,
                          icon: const Icon(Icons.refresh),
                          onPressed: state.options.isValid
                              ? _viewModel.regenerate
                              : null,
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.s),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildGeneratedValue(theme, l10n, state),
                          if (state.isValid) ...[
                            const SizedBox(height: AppSpacing.s),
                            LinearProgressIndicator(
                              value: (state.entropyBits / 128).clamp(0, 1),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              state.entropyBits < 40
                                  ? l10n.generatorStrengthLow
                                  : state.entropyBits < 80
                                  ? l10n.generatorStrengthMedium
                                  : l10n.generatorStrengthHigh,
                            ),
                            Text(
                              l10n.generatorEntropy(state.entropyBits.floor()),
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            if (passphrase.isEnabled)
              _section(l10n.generatorPassphrase, [
                _QuantityControl(
                  inputKey: const ValueKey('generator-word-count'),
                  label: l10n.generatorWordCount,
                  value: passphrase.wordCount,
                  maximum: maxWordCount,
                  sliderMaximum: AppLimits.generatedWords,
                  liveUpdateMaximum: AppLimits.generatedWords,
                  onChanged: (value) =>
                      _updatePassphrase(passphrase.copyWith(wordCount: value)),
                ),
                Wrap(
                  spacing: AppSpacing.s,
                  runSpacing: AppSpacing.s,
                  children: [
                    for (final (wordCase, label) in [
                      (WordCase.lowercase, l10n.generatorCaseLower),
                      (WordCase.uppercase, l10n.generatorCaseUpper),
                      (WordCase.pascalCase, l10n.generatorCasePascal),
                    ])
                      ChoiceChip(
                        showCheckmark: false,
                        label: Text(label),
                        selected: passphrase.wordCase == wordCase,
                        onSelected: (_) => _updatePassphrase(
                          passphrase.copyWith(wordCase: wordCase),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.m),
                Text(
                  l10n.generatorSeparator,
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: AppSpacing.s),
                _equalChips(['-', l10n.generatorSpace, '.', '_'], (
                  index,
                  label,
                ) {
                  final separator = ['-', ' ', '.', '_'][index];
                  return ChoiceChip(
                    showCheckmark: false,
                    label: label,
                    selected: passphrase.separator == separator,
                    onSelected: (_) {
                      _separator.text = separator;
                      _updatePassphrase(
                        passphrase.copyWith(separator: separator),
                      );
                    },
                  );
                }),
                const SizedBox(height: AppSpacing.s),
                TextField(
                  controller: _separator,
                  enableIMEPersonalizedLearning: false,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(AppLimits.wordSeparator),
                  ],
                  decoration: InputDecoration(
                    labelText: l10n.generatorCustomSeparator,
                  ),
                  onChanged: (text) =>
                      _updatePassphrase(passphrase.copyWith(separator: text)),
                ),
              ]),
            if (charset.isEnabled)
              _section(l10n.entryPassword, [
                _QuantityControl(
                  inputKey: const ValueKey('generator-password-length'),
                  label: l10n.generatorLength,
                  value: charset.length,
                  minimum: charset.minimumLength,
                  maximum: maxCharsetLength,
                  sliderMaximum: AppLimits.generatedLength,
                  onChanged: (value) =>
                      _updateCharset(charset.copyWith(length: value)),
                ),
                _equalChips(['A-Z', 'a-z', '0-9', '!@#', '§©®'], (
                  index,
                  label,
                ) {
                  final group = [
                    CharGroup.upperCase,
                    CharGroup.lowerCase,
                    CharGroup.digits,
                    CharGroup.specials,
                    CharGroup.specialsExtended,
                  ][index];
                  return FilterChip(
                    showCheckmark: false,
                    tooltip:
                        group == CharGroup.specials ||
                            group == CharGroup.specialsExtended
                        ? '${_groupLabel(l10n, group)} (${group.chars.characters.toSet().join()})'
                        : _groupLabel(l10n, group),
                    label: label,
                    selected: charset.groups.contains(group),
                    onSelected:
                        charset.groups.length == 1 &&
                            charset.distinctRequiredCharacters.isEmpty &&
                            charset.groups.contains(group)
                        ? null
                        : (selected) => _toggleGroup(group, selected),
                  );
                }),
                const SizedBox(height: AppSpacing.m),
                Text(
                  l10n.generatorRequiredCharacters,
                  style: theme.textTheme.titleSmall,
                ),
                TextField(
                  key: const ValueKey('generator-required-characters'),
                  controller: _required,
                  enableIMEPersonalizedLearning: false,
                  autocorrect: false,
                  enableSuggestions: false,
                  inputFormatters: [const _DistinctCharactersFormatter()],
                  decoration: const InputDecoration(),
                  onChanged: (text) => _updateCharset(
                    charset.copyWith(requiredCharacters: text),
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.generatorRequiredCharactersHint,
                  key: const ValueKey('generator-required-description'),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.m),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.generatorExcludeLookAlike(lookAlikeChars)),
                  value: charset.excludeLookAlike,
                  onChanged: (value) =>
                      _updateCharset(charset.copyWith(excludeLookAlike: value)),
                ),
              ]),
          ],
        ),
      ),
    );
  }

  Future<void> _showFullPasswordSheet() {
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context, rootNavigator: true);
    final materialL10n = MaterialLocalizations.of(context);
    final route = ModalBottomSheetRoute<void>(
      capturedThemes: InheritedTheme.capture(
        from: context,
        to: navigator.context,
      ),
      barrierLabel: materialL10n.scrimLabel,
      barrierOnTapHint: materialL10n.scrimOnTapHint(
        materialL10n.bottomSheetLabel,
      ),
      modalBarrierColor: Theme.of(context).bottomSheetTheme.modalBarrierColor,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => _FullPasswordSheet(
        title: l10n.entryPassword,
        copyTooltip: l10n.entryCopy(l10n.entryPassword),
        regenerateTooltip: l10n.generatorRegenerate,
        provider: _provider,
        onCopy: _copy,
        onRegenerate: _viewModel.regenerate,
      ),
    );
    return navigator.push(route);
  }

  Widget _buildGeneratedValue(
    ThemeData theme,
    AppLocalizations l10n,
    GeneratorState state,
  ) {
    final monoStyle = theme.textTheme.titleMedium?.copyWith(
      fontFamily: 'monospace',
    );
    if (!state.isValid) {
      return Text(
        state.options.isValid ? l10n.generatorNoValue : l10n.generatorInvalid,
        key: GeneratorView.valueKey,
        style: state.options.isValid
            ? theme.textTheme.bodyMedium
            : theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.error,
              ),
      );
    }
    final value = state.value;
    if (value.length > AppLimits.generatedPreviewCollapseLength) {
      final preview = value.characters
          .take(AppLimits.generatedPreviewCollapseLength)
          .join();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              children: [
                ..._coloredSpans(theme, preview.characters, monoStyle),
                TextSpan(text: '…', style: monoStyle),
              ],
            ),
            key: GeneratorView.valueKey,
            style: monoStyle,
          ),
          TextButton.icon(
            key: const ValueKey('generator-value-toggle'),
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, 48),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: _showFullPasswordSheet,
            icon: const Icon(Icons.open_in_full),
            label: Text(l10n.generatorShowFull),
          ),
        ],
      );
    }
    return Text.rich(
      TextSpan(children: _coloredSpans(theme, value.characters, monoStyle)),
      key: GeneratorView.valueKey,
      style: monoStyle,
    );
  }

  Widget _section(String title, List<Widget> children) => ExpandableSection(
    title: title,
    collapsible: false,
    margin: const EdgeInsets.symmetric(vertical: AppSpacing.s),
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.m,
          0,
          AppSpacing.m,
          AppSpacing.m,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    ],
  );

  Widget _equalChips(
    List<String> labels,
    Widget Function(int, Widget) buildChip,
  ) => LayoutBuilder(
    builder: (context, constraints) {
      final style = Theme.of(context).textTheme.labelLarge;
      var labelWidth = 0.0;
      for (final label in labels) {
        final painter = TextPainter(
          text: TextSpan(text: label, style: style),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout();
        if (painter.width > labelWidth) labelWidth = painter.width;
        painter.dispose();
      }
      final width = (labelWidth + AppSpacing.m * 2).clamp(
        0.0,
        constraints.maxWidth,
      );
      return Wrap(
        spacing: AppSpacing.s,
        runSpacing: AppSpacing.s,
        children: [
          for (var index = 0; index < labels.length; index++)
            SizedBox(
              width: width,
              child: buildChip(
                index,
                SizedBox(
                  width: width - AppSpacing.m * 2,
                  child: Text(
                    labels[index],
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.visible,
                    softWrap: false,
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );

  static String _profileDescription(AppLocalizations l10n, String name) =>
      switch (name) {
        'Simple12' => l10n.generatorProfileSimple,
        'Special12' => l10n.generatorProfileSpecial,
        'Password64' => l10n.generatorProfileLong,
        'Passphrase7' => l10n.generatorProfileWords,
        _ => l10n.generatorProfileCombined,
      };

  static String _groupLabel(AppLocalizations l10n, CharGroup group) =>
      switch (group) {
        CharGroup.upperCase => l10n.generatorUpperCase,
        CharGroup.lowerCase => l10n.generatorLowerCase,
        CharGroup.digits => l10n.generatorDigits,
        CharGroup.minus => l10n.generatorMinus,
        CharGroup.underline => l10n.generatorUnderline,
        CharGroup.space => l10n.generatorSpace,
        CharGroup.specials => l10n.generatorSpecials,
        CharGroup.specialsExtended => l10n.generatorSpecialsExtended,
        CharGroup.brackets => l10n.generatorBrackets(CharGroup.brackets.chars),
      };
}

class _DistinctCharactersFormatter extends TextInputFormatter {
  const _DistinctCharactersFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (!newValue.composing.isCollapsed) return newValue;
    final text = normalizeRequiredCharacters(newValue.text);
    if (text == newValue.text) return newValue;
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

class _QuantityControl extends StatefulWidget {
  const _QuantityControl({
    required this.inputKey,
    required this.label,
    required this.value,
    required this.maximum,
    this.sliderMaximum,
    this.liveUpdateMaximum,
    this.minimum = 1,
    required this.onChanged,
  });
  final Key inputKey;
  final String label;
  final int value;
  final int maximum;
  final int? sliderMaximum;
  final int? liveUpdateMaximum;
  final int minimum;
  final ValueChanged<int> onChanged;

  @override
  State<_QuantityControl> createState() => _QuantityControlState();
}

class _QuantityControlState extends State<_QuantityControl> {
  late final TextEditingController _controller;
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: '${widget.value}');
    _focus.addListener(_focusChanged);
  }

  void _focusChanged() {
    if (!_focus.hasFocus) _commit();
  }

  void _setText(int value) {
    _controller.value = TextEditingValue(
      text: '$value',
      selection: const TextSelection.collapsed(offset: 0),
    );
  }

  void _commit() {
    final value = (int.tryParse(_controller.text) ?? widget.value).clamp(
      widget.minimum,
      widget.maximum,
    );
    _setText(value);
    if (value != widget.value) widget.onChanged(value);
  }

  @override
  void didUpdateWidget(covariant _QuantityControl oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value &&
        int.tryParse(_controller.text) != widget.value) {
      _setText(widget.value);
    }
  }

  @override
  void dispose() {
    _focus.removeListener(_focusChanged);
    _focus.dispose();
    _controller.dispose();
    super.dispose();
  }

  double _measureDigitsWidth(
    BuildContext context,
    int maxDigits,
    TextStyle? style,
    TextScaler scaler,
  ) {
    final direction = Directionality.of(context);
    final locale = Localizations.maybeLocaleOf(context);
    final effectiveStyle = DefaultTextStyle.of(context).style.merge(style);
    var maxWidth = 0.0;
    for (final digit in const ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9']) {
      final painter = TextPainter(
        text: TextSpan(text: digit * maxDigits, style: effectiveStyle),
        textDirection: direction,
        locale: locale,
        textScaler: scaler,
      )..layout();
      if (painter.width > maxWidth) maxWidth = painter.width;
      painter.dispose();
    }
    return maxWidth;
  }

  @override
  Widget build(BuildContext context) {
    final sliderMax = widget.sliderMaximum ?? widget.maximum;
    final effectiveSliderMax = math.max(widget.minimum, sliderMax);
    final maxDigits = math.max(3, widget.maximum.toString().length);
    final scaler = MediaQuery.textScalerOf(context);
    final digitStyle = Theme.of(context).textTheme.titleLarge
        ?.copyWith(color: AppColors.ink);
    final boxHeight = scaler.scale(AppGeneratorLayout.quantitySide);
    final desiredWidth = math.max(
      boxHeight,
      _measureDigitsWidth(context, maxDigits, digitStyle, scaler) +
          AppGeneratorLayout.quantityCaretInset +
          AppGeneratorLayout.quantityHorizontalPadding * 2 +
          AppGeneratorLayout.quantitySafetyPadding,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label),
        Row(
          children: [
            IconButton(
              tooltip: '${widget.label} −',
              icon: const Icon(Icons.remove),
              onPressed: widget.value > widget.minimum
                  ? () => widget.onChanged(widget.value - 1)
                  : null,
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => Center(
                  child: SizedBox(
                    width: math.min(desiredWidth, constraints.maxWidth),
                    height: boxHeight,
                    child: Material(
                      color: AppColors.white,
                      shape:
                          Theme.of(context).chipTheme.shape ??
                          AppGeneratorLayout.quantityShape,
                      clipBehavior: Clip.antiAlias,
                      // Compensa lo spazio finale del cursore per centrare le cifre.
                      child: Transform.translate(
                        offset: const Offset(
                          AppGeneratorLayout.quantityCaretInset / 2,
                          0,
                        ),
                        child: Semantics(
                          label: widget.label,
                          child: Center(
                            child: TextField(
                              key: widget.inputKey,
                              controller: _controller,
                              focusNode: _focus,
                              enableIMEPersonalizedLearning: false,
                              keyboardType: TextInputType.number,
                              cursorWidth: AppGeneratorLayout.quantityCursorWidth,
                              textInputAction: TextInputAction.done,
                              maxLines: 1,
                              textAlign: TextAlign.center,
                              textAlignVertical: TextAlignVertical.center,
                              style: digitStyle,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(maxDigits),
                              ],
                              decoration: const InputDecoration(
                                isDense: true,
                                border: InputBorder.none,
                                filled: true,
                                fillColor: AppColors.white,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: AppGeneratorLayout.quantityHorizontalPadding,
                                ),
                              ),
                              onTap: () => _controller.selection = TextSelection(
                                baseOffset: 0,
                                extentOffset: _controller.text.length,
                              ),
                              onChanged: (text) {
                                final value = int.tryParse(text);
                                if (value != null &&
                                    value >= widget.minimum &&
                                    value <= widget.maximum &&
                                    value <= (widget.liveUpdateMaximum ?? AppLimits.generatedPreviewCollapseLength)) {
                                  widget.onChanged(value);
                                }
                              },
                              onEditingComplete: () {
                                _commit();
                                _focus.unfocus();
                              },
                              onTapOutside: (_) => _focus.unfocus(),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: '${widget.label} +',
              icon: const Icon(Icons.add),
              onPressed: widget.value < widget.maximum
                  ? () => widget.onChanged(widget.value + 1)
                  : null,
            ),
          ],
        ),
        Slider(
          min: widget.minimum.toDouble(),
          max: effectiveSliderMax.toDouble(),
          divisions: effectiveSliderMax > widget.minimum
              ? effectiveSliderMax - widget.minimum
              : null,
          label: '${widget.value.clamp(widget.minimum, effectiveSliderMax)}',
          value: widget.value
              .clamp(widget.minimum, effectiveSliderMax)
              .toDouble(),
          semanticFormatterCallback: (value) =>
              '${widget.label}: ${value.round()}',
          onChanged: effectiveSliderMax > widget.minimum
              ? (value) => widget.onChanged(value.round())
              : null,
        ),
      ],
    );
  }
}

Color _characterColor(ThemeData theme, String char) {
  if (CharGroup.specials.chars.contains(char)) {
    return theme.brightness == Brightness.dark
        ? AppGeneratorColors.symbolDark
        : AppGeneratorColors.symbolLight;
  }
  if (CharGroup.specialsExtended.chars.contains(char)) {
    return theme.colorScheme.error;
  }
  if (CharGroup.digits.chars.contains(char)) return theme.colorScheme.primary;
  return theme.colorScheme.onSurface;
}

/// Raggruppa caratteri adiacenti con lo stesso colore per ridurre gli span.
List<InlineSpan> _coloredSpans(
  ThemeData theme,
  Iterable<String> chars,
  TextStyle? baseStyle,
) {
  final spans = <InlineSpan>[];
  Color? currentColor;
  final buffer = StringBuffer();
  void flush() {
    if (buffer.isEmpty) return;
    spans.add(
      TextSpan(
        text: buffer.toString(),
        style: baseStyle?.copyWith(color: currentColor),
      ),
    );
    buffer.clear();
  }

  for (final char in chars) {
    final color = _characterColor(theme, char);
    if (color != currentColor) {
      flush();
      currentColor = color;
    }
    buffer.write(char);
  }
  flush();
  return spans;
}

/// Pannello inferiore per leggere tutta la password colorata senza lag.
class _FullPasswordSheet extends ConsumerStatefulWidget {
  const _FullPasswordSheet({
    required this.title,
    required this.copyTooltip,
    required this.regenerateTooltip,
    required this.provider,
    required this.onCopy,
    required this.onRegenerate,
  });

  final String title;
  final String copyTooltip;
  final String regenerateTooltip;
  final NotifierProvider<GeneratorViewModel, GeneratorState> provider;
  final VoidCallback onCopy;
  final VoidCallback onRegenerate;

  @override
  ConsumerState<_FullPasswordSheet> createState() => _FullPasswordSheetState();
}

class _FullPasswordSheetState extends ConsumerState<_FullPasswordSheet> {
  String _cachedValue = '';
  double _cachedWidth = 0;
  TextScaler _cachedScaler = TextScaler.noScaling;
  List<String> _lines = const [];

  // Misura ogni carattere distinto una sola volta così anche con font
  // proporzionali o simboli larghi (es. su iOS quando 'monospace' ricade sul
  // font di sistema) nessuna riga va a capo creando caratteri orfani.
  List<String> _linesForWidth({
    required String value,
    required double maxWidth,
    required TextStyle? style,
    required TextDirection direction,
    required Locale? locale,
    required TextScaler scaler,
  }) {
    if (_cachedValue == value &&
        _cachedWidth == maxWidth &&
        _cachedScaler == scaler &&
        _lines.isNotEmpty) {
      return _lines;
    }
    _cachedValue = value;
    _cachedWidth = maxWidth;
    _cachedScaler = scaler;
    final glyphWidths = <String, double>{};
    double measure(String char) => glyphWidths.putIfAbsent(char, () {
      final painter = TextPainter(
        text: TextSpan(text: char, style: style),
        textDirection: direction,
        locale: locale,
        textScaler: scaler,
      )..layout();
      final width = painter.width;
      painter.dispose();
      return width;
    });
    final availableWidth = math.max(1.0, maxWidth - 4.0);
    final result = <String>[];
    final buffer = StringBuffer();
    var lineWidth = 0.0;
    for (final char in value.characters) {
      final width = measure(char);
      if (buffer.isNotEmpty && lineWidth + width > availableWidth) {
        result.add(buffer.toString());
        buffer.clear();
        lineWidth = 0;
      }
      buffer.write(char);
      lineWidth += width;
    }
    if (buffer.isNotEmpty) result.add(buffer.toString());
    _lines = result;
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(widget.provider.select((state) => state.value));
    final theme = Theme.of(context);
    final monoStyle = theme.textTheme.titleMedium?.copyWith(
      fontFamily: 'monospace',
    );
    final sheetHeight = MediaQuery.sizeOf(context).height *
        AppGeneratorLayout.fullPasswordSheetHeightFactor;
    return SafeArea(
      child: SizedBox(
        height: sheetHeight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.l,
                0,
                AppSpacing.s,
                AppSpacing.s,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: Text(
                        widget.title,
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                  ),
                  IconButton(
                    key: const ValueKey('generator-full-password-copy'),
                    tooltip: widget.copyTooltip,
                    icon: const Icon(Icons.content_copy_outlined),
                    onPressed: widget.onCopy,
                  ),
                  IconButton(
                    key: const ValueKey('generator-full-password-regenerate'),
                    tooltip: widget.regenerateTooltip,
                    icon: const Icon(Icons.refresh),
                    onPressed: widget.onRegenerate,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.l,
                  AppSpacing.s,
                  AppSpacing.l,
                  AppSpacing.m,
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final effectiveStyle = DefaultTextStyle.of(
                      context,
                    ).style.merge(monoStyle);
                    final lines = _linesForWidth(
                      value: value,
                      maxWidth: constraints.maxWidth,
                      style: effectiveStyle,
                      direction: Directionality.of(context),
                      locale: Localizations.maybeLocaleOf(context),
                      scaler: MediaQuery.textScalerOf(context),
                    );
                    return ListView.builder(
                      key: const ValueKey('generator-full-password-list'),
                      itemCount: lines.length,
                      itemBuilder: (context, index) => Text.rich(
                        TextSpan(
                          children: _coloredSpans(
                            theme,
                            lines[index].characters,
                            monoStyle,
                          ),
                        ),
                        style: monoStyle,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Nome del profilo da salvare.
class _ProfileNameDialog extends StatefulWidget {
  const _ProfileNameDialog();

  @override
  State<_ProfileNameDialog> createState() => _ProfileNameDialogState();
}

class _ProfileNameDialogState extends State<_ProfileNameDialog> {
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _save() {
    if (_name.text.trim().isEmpty) return;
    Navigator.of(context).pop(_name.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppDialog(
      title: Text(l10n.generatorSaveProfile),
      body: Text(l10n.dialogProfileBody),
      content: TextField(
        controller: _name,
        autofocus: true,
        enableIMEPersonalizedLearning: false,
        inputFormatters: [
          LengthLimitingTextInputFormatter(AppLimits.fieldName),
        ],
        onSubmitted: (_) => _save(),
        decoration: InputDecoration(labelText: l10n.generatorProfileName),
      ),
      actions: [
        AppDialogAction(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        AppDialogAction(onPressed: _save, child: Text(l10n.entryEditSave)),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:madar_application/madar_application.dart';

import '../accounts/account_document.dart';
import '../l10n/l10n.dart';
import '../shell/locale_view_model.dart';
import '../shell/shell_routes.dart';
import '../ui/components.dart';
import '../ui/dialogs.dart';
import '../ui/theme.dart';
import 'account_settings.dart';
import 'account_settings_controller.dart';
import 'portable_settings_controller.dart';

/// Selected C7 reference presentation. Account backup/import/recovery stays in
/// the supplied existing data surface, with its original confirmation gates.
class SettingsSurface extends StatefulWidget {
  const SettingsSurface({
    super.key,
    this.controller,
    this.portableController,
    required this.dataSurface,
    this.onPendingChanged,
    this.onNavigate,
    this.onSave,
    this.onReconcile,
    this.onUndo,
    this.localeViewModel,
    this.appVersion = '0.0.0+1',
  }) : assert((controller == null) != (portableController == null));
  final AccountSettingsController? controller;
  final PortableSettingsController? portableController;
  final Widget dataSurface;
  final ValueChanged<bool>? onPendingChanged;
  final ValueChanged<String>? onNavigate;
  final Future<CapabilityResult<void>> Function()? onSave, onReconcile;
  final VoidCallback? onUndo;

  /// Device-local display language; the section is hidden when absent.
  final LocaleViewModel? localeViewModel;
  final String appVersion;
  @override
  State<SettingsSurface> createState() => _SettingsSurfaceState();
}

class _SettingsSurfaceState extends State<SettingsSurface> {
  final _name = TextEditingController(),
      _contact = TextEditingController(),
      _footer = TextEditingController(),
      _newType = TextEditingController();
  _SettingsSection _section = _SettingsSection.restaurant;
  bool _saving = false;
  // Resolved at build so a language switch re-renders the latest message.
  String Function()? _message;
  AccountSettingsValues get _values =>
      widget.controller?.values ?? widget.portableController!.values;
  bool get _dirty =>
      widget.controller?.isDirty ?? widget.portableController!.isDirty;
  bool get _busy =>
      _saving || (widget.controller?.isBusy ?? widget.portableController!.busy);
  bool get _unknown =>
      widget.portableController?.needsReadback ??
      widget.controller!.repository.hasUnknownWrite;
  AppLocalizations get _l10n => l10nOf(context);
  AccountDocument get _account =>
      widget.controller?.repository.document ??
      widget.portableController!.account;
  @override
  void initState() {
    super.initState();
    _syncFields();
    widget.portableController?.addListener(_external);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _pending();
    });
  }

  @override
  void didUpdateWidget(SettingsSurface oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.portableController != widget.portableController) {
      oldWidget.portableController?.removeListener(_external);
      widget.portableController?.addListener(_external);
    }
    if (oldWidget.controller != widget.controller ||
        oldWidget.portableController != widget.portableController) {
      _syncFields();
    }
    // The language section is hidden without a locale model; never keep it
    // selected after the model is removed.
    if (widget.localeViewModel == null &&
        _section == _SettingsSection.language) {
      _section = _SettingsSection.restaurant;
    }
    // Legacy repository readback can clear uncertainty without replacing the
    // settings editor; refresh the shell's pending navigation signal as well.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _pending();
    });
  }

  void _syncFields() {
    for (final pair in [
      (_name, _values.name),
      (_contact, _values.contact),
      (_footer, _values.footer),
    ]) {
      if (pair.$1.text != pair.$2) pair.$1.text = pair.$2;
    }
  }

  void _external() {
    if (mounted) {
      setState(_syncFields);
      _pending();
    }
  }

  void _pending() => widget.onPendingChanged?.call(
    _dirty || _newType.text.isNotEmpty || _busy || _unknown,
  );
  void _replace(AccountSettingsValues next) {
    widget.controller?.replace(next);
    widget.portableController?.replace(next);
    setState(() {
      _message = null;
    });
    _pending();
  }

  bool _workflow(AccountSettingsValues next) {
    try {
      (AccountSettingsDraft(_account)..replace(next)).prepareSave(_account);
      _replace(next);
      return true;
    } on Object {
      setState(() {
        _message = () => _l10n.settingsInvalidOrderType;
      });
      return false;
    }
  }

  void _moveType(String name, int delta) {
    final list = [..._values.activeOrderTypes];
    final index = list.indexOf(name), target = list.indexOf(name) + delta;
    if (index < 0 || target < 0 || target >= list.length) return;
    list.insert(target, list.removeAt(index));
    _workflow(_values.copyWith(activeOrderTypes: list));
  }

  Future<void> _save() async {
    if (_busy) return;
    if (_newType.text.isNotEmpty) {
      setState(() {
        _message = () => _l10n.settingsAddPendingTypeFirst;
      });
      return;
    }
    setState(() {
      _saving = true;
    });
    _pending();
    try {
      final result =
          await (widget.onSave?.call() ??
              widget.controller?.save() ??
              widget.portableController!.save());
      if (!mounted) return;
      final unknown = _unknown;
      setState(() {
        _message = () => result is CapabilitySuccess<void>
            ? _l10n.settingsSavedSuccess
            : unknown
            ? _l10n.settingsSaveUnknown
            : _l10n.settingsSaveFailed;
        _syncFields();
      });
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
        _pending();
      }
    }
  }

  void _discard() {
    widget.controller?.discard();
    widget.portableController?.discard();
    setState(() {
      _newType.clear();
      _syncFields();
      _message = null;
    });
    _pending();
  }

  Future<void> _rename(String name) async {
    var edited = name;
    final value = await showDakhlDialog<String>(
      context: context,
      title: _l10n.settingsRenameOrderTypeTitle,
      body: TextFormField(
        initialValue: name,
        onChanged: (v) => edited = v,
        autofocus: true,
        maxLength: 60,
        decoration: InputDecoration(
          labelText: _l10n.settingsOrderTypeNameLabel,
        ),
      ),
      actions: [
        DakhlButton(
          label: _l10n.actionCancel,
          onPressed: () => Navigator.of(context).pop(),
        ),
        DakhlButton(
          label: _l10n.actionSave,
          onPressed: () => Navigator.of(context).pop(edited.trim()),
        ),
      ],
    );
    if (value != null && mounted) {
      _workflow(
        _values.copyWith(
          activeOrderTypes: [
            for (final t in _values.activeOrderTypes) t == name ? value : t,
          ],
          disabledOrderTypes: [
            for (final t in _values.disabledOrderTypes) t == name ? value : t,
          ],
        ),
      );
    }
  }

  Widget _identity() => LayoutBuilder(
    builder: (context, constraints) {
      final form = DakhlPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _l10n.settingsReceiptFormTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            TextField(
              key: const Key('settings-name'),
              controller: _name,
              maxLength: 100,
              decoration: InputDecoration(
                labelText: _l10n.settingsRestaurantNameLabel,
              ),
              onChanged: (v) => _replace(_values.copyWith(name: v)),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _contact,
              maxLength: 160,
              decoration: InputDecoration(
                labelText: _l10n.settingsContactLabel,
              ),
              onChanged: (v) => _replace(_values.copyWith(contact: v)),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _footer,
              maxLength: 300,
              decoration: InputDecoration(labelText: _l10n.settingsFooterLabel),
              onChanged: (v) => _replace(_values.copyWith(footer: v)),
            ),
          ],
        ),
      );
      final preview = DakhlPanel(
        child: Column(
          children: [
            Text(_l10n.settingsLivePreviewTitle),
            const SizedBox(height: 24),
            Text(
              _values.name.isEmpty
                  ? _l10n.settingsYourRestaurantPlaceholder
                  : _values.name,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(_values.contact),
            const SizedBox(height: 28),
            const Divider(),
            Text(_l10n.settingsPreviewColumns),
            const SizedBox(height: 36),
            Text(_l10n.settingsPreviewSampleBody),
            const SizedBox(height: 36),
            const Divider(),
            Text(_values.footer),
            const SizedBox(height: 20),
            Text(_l10n.settingsPreviewNote),
          ],
        ),
      );
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            _l10n.settingsReceiptHeading,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Text(_l10n.settingsReceiptSubheading),
          const SizedBox(height: 24),
          if (constraints.maxWidth >= 950)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: form),
                const SizedBox(width: 24),
                SizedBox(width: 320, child: preview),
              ],
            )
          else ...[
            form,
            const SizedBox(height: 20),
            preview,
          ],
        ],
      );
    },
  );
  Widget _workflowSection() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        _l10n.settingsWorkflowHeading,
        style: Theme.of(context).textTheme.titleLarge,
      ),
      Text(_l10n.settingsWorkflowSubheading),
      const SizedBox(height: 24),
      DakhlPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _l10n.settingsTopBarShortcutsTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(_l10n.settingsTopBarShortcutsHint),
            const SizedBox(height: 20),
            LayoutBuilder(
              builder: (context, box) => Wrap(
                spacing: 14,
                runSpacing: 14,
                children: [
                  for (var i = 0; i < _values.shortcuts.length; i++)
                    SizedBox(
                      width: box.maxWidth < 500
                          ? box.maxWidth
                          : (box.maxWidth - 28) / 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          DropdownButtonFormField<String>(
                            key: ValueKey(
                              'shortcut-$i-${_values.shortcuts[i]}',
                            ),
                            initialValue: _values.shortcuts[i],
                            isExpanded: true,
                            decoration: InputDecoration(
                              labelText: _l10n.shortcutSlotLabel(i + 1),
                            ),
                            items: [
                              DropdownMenuItem(
                                value: '',
                                child: Text(_l10n.shortcutNone),
                              ),
                              for (final route in ShellRoutes.destinations)
                                DropdownMenuItem(
                                  value: route.id,
                                  child: Text(
                                    ShellRoutes.labelFor(route.id, _l10n),
                                  ),
                                ),
                            ],
                            onChanged: _busy
                                ? null
                                : (value) {
                                    final list = [..._values.shortcuts]
                                      ..[i] = value!;
                                    _workflow(
                                      _values.copyWith(shortcuts: list),
                                    );
                                  },
                          ),
                          TextButton(
                            onPressed: _busy || i == 0
                                ? null
                                : () {
                                    final list = [..._values.shortcuts];
                                    final previous = list[i - 1];
                                    list[i - 1] = list[i];
                                    list[i] = previous;
                                    _workflow(
                                      _values.copyWith(shortcuts: list),
                                    );
                                  },
                            child: Text(_l10n.settingsMoveShortcutEarlier),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 20),
      DakhlPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _l10n.settingsOrderTypesTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(_l10n.settingsOrderTypesHint),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              key: ValueKey('default-${_values.activeOrderTypes.first}'),
              initialValue: _values.activeOrderTypes.first,
              decoration: InputDecoration(
                labelText: _l10n.settingsDefaultOrderTypeLabel,
              ),
              items: [
                for (final t in _values.activeOrderTypes)
                  DropdownMenuItem(value: t, child: Text(t)),
              ],
              onChanged: _busy
                  ? null
                  : (t) => _workflow(
                      _values.copyWith(
                        activeOrderTypes: [
                          t!,
                          ..._values.activeOrderTypes.where((x) => x != t),
                        ],
                      ),
                    ),
            ),
            const SizedBox(height: 16),
            for (final t in [
              ..._values.activeOrderTypes,
              ..._values.disabledOrderTypes,
            ])
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                children: [
                  Text(t),
                  if (_values.activeOrderTypes.contains(t)) ...[
                    IconButton(
                      tooltip: _l10n.settingsMoveUp,
                      onPressed: _busy || _values.activeOrderTypes.first == t
                          ? null
                          : () => _moveType(t, -1),
                      icon: const Icon(Icons.arrow_upward, size: 18),
                    ),
                    IconButton(
                      tooltip: _l10n.settingsMoveDown,
                      onPressed: _busy || _values.activeOrderTypes.last == t
                          ? null
                          : () => _moveType(t, 1),
                      icon: const Icon(Icons.arrow_downward, size: 18),
                    ),
                  ],
                  TextButton(
                    onPressed: _busy ? null : () => _rename(t),
                    child: Text(_l10n.actionEdit),
                  ),
                  TextButton(
                    onPressed: _busy
                        ? null
                        : () {
                            final enabled = _values.activeOrderTypes.contains(
                              t,
                            );
                            _workflow(
                              _values.copyWith(
                                activeOrderTypes: enabled
                                    ? _values.activeOrderTypes
                                          .where((x) => x != t)
                                          .toList()
                                    : [..._values.activeOrderTypes, t],
                                disabledOrderTypes: enabled
                                    ? [..._values.disabledOrderTypes, t]
                                    : _values.disabledOrderTypes
                                          .where((x) => x != t)
                                          .toList(),
                              ),
                            );
                          },
                    child: Text(
                      _values.activeOrderTypes.contains(t)
                          ? _l10n.actionDisable
                          : _l10n.actionEnable,
                    ),
                  ),
                  TextButton(
                    onPressed: _busy
                        ? null
                        : () => _workflow(
                            _values.copyWith(
                              activeOrderTypes: _values.activeOrderTypes
                                  .where((x) => x != t)
                                  .toList(),
                              disabledOrderTypes: _values.disabledOrderTypes
                                  .where((x) => x != t)
                                  .toList(),
                            ),
                          ),
                    child: Text(_l10n.actionDelete),
                  ),
                ],
              ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _newType,
                    onChanged: (_) {
                      setState(() {});
                      _pending();
                    },
                    maxLength: 60,
                    decoration: InputDecoration(
                      labelText: _l10n.settingsNewOrderTypeLabel,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: _busy
                      ? null
                      : () {
                          final accepted = _workflow(
                            _values.copyWith(
                              activeOrderTypes: [
                                ..._values.activeOrderTypes,
                                _newType.text.trim(),
                              ],
                            ),
                          );
                          if (accepted) _newType.clear();
                          _pending();
                        },
                  child: Text(_l10n.actionAdd),
                ),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 20),
      DakhlPanel(
        child: Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            Text(_l10n.settingsManageListsTitle),
            for (final item in [
              ('categories', _l10n.settingsListCategories),
              ('materials', _l10n.settingsListMaterials),
              ('inventory', _l10n.settingsListInventory),
            ])
              DakhlButton(
                label: item.$2,
                onPressed: widget.onNavigate == null
                    ? null
                    : () => widget.onNavigate!(item.$1),
              ),
          ],
        ),
      ),
    ],
  );
  List<_SettingsSection> get _sections => [
    for (final section in _SettingsSection.values)
      if (section != _SettingsSection.language ||
          widget.localeViewModel != null)
        section,
  ];

  Widget _languageSection() {
    final model = widget.localeViewModel!;
    return ListenableBuilder(
      listenable: model,
      builder: (context, _) {
        final l10n = l10nOf(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.languageSectionTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(l10n.languageSectionSubtitle),
            const SizedBox(height: 24),
            DakhlPanel(
              // Rebuild the selector when the language changes elsewhere
              // (e.g. a late saved-preference read); initialValue is read once.
              key: ValueKey('language-panel-${model.languageCode}'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropdownButtonFormField<String>(
                    key: const Key('settings-language-selector'),
                    initialValue: model.languageCode,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l10n.languageFieldLabel,
                    ),
                    items: [
                      DropdownMenuItem(
                        value: 'en',
                        child: Text(l10n.languageEnglishOption),
                      ),
                      DropdownMenuItem(
                        value: 'ar',
                        child: Text(l10n.languageArabicOption),
                      ),
                    ],
                    onChanged: (code) {
                      if (code != null) model.setLocale(Locale(code));
                    },
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${l10n.languageReadoutLabel}: '
                    '${model.isRtl ? l10n.languageCurrentSummaryAr : l10n.languageCurrentSummaryEn}',
                  ),
                  if (model.failureCode != null) ...[
                    const SizedBox(height: 12),
                    DakhlStatus(
                      message: l10n.settingsLanguageSessionOnly,
                      kind: DakhlStatusKind.info,
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _about() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        _l10n.settingsAboutHeading,
        style: Theme.of(context).textTheme.titleLarge,
      ),
      Text(_l10n.settingsAboutSubtitle),
      const SizedBox(height: 24),
      DakhlPanel(
        child: Wrap(
          spacing: 48,
          runSpacing: 24,
          children: [
            Text('${_l10n.settingsAboutAppVersion}\n${widget.appVersion}'),
            Text(
              '${_l10n.languageReadoutLabel}\n${_l10n.isRtl ? _l10n.languageCurrentSummaryAr : _l10n.languageCurrentSummaryEn}',
            ),
            Text(
              '${_l10n.settingsAboutCurrencyLabel}\n${_l10n.currencyFullName}',
            ),
            Text(
              '${_l10n.settingsAboutStorageLabel}\n${_l10n.settingsAboutStorageValue}',
            ),
          ],
        ),
      ),
      const SizedBox(height: 20),
      DakhlPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(_l10n.settingsAccountingNotesTitle),
            Text(_l10n.settingsAccountingNote1),
            const Divider(),
            Text(_l10n.settingsAccountingNote2),
            const Divider(),
            Text(_l10n.settingsAccountingNote3),
          ],
        ),
      ),
      const SizedBox(height: 20),
      DakhlPanel(
        child: Wrap(
          spacing: 20,
          children: [
            Text(_l10n.settingsUndoLastChangeLabel),
            DakhlButton(
              label: _l10n.settingsUndoLastChangeButton,
              onPressed: widget.onUndo,
            ),
          ],
        ),
      ),
    ],
  );
  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_dirty && _newType.text.isEmpty && !_busy && !_unknown,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _l10n.settingsPageTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              Text(_l10n.settingsPageSubtitle),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              for (final section in _sections)
                TextButton(
                  key: Key('settings-tab-${section.name}'),
                  onPressed: () => setState(() {
                    _section = section;
                  }),
                  style: TextButton.styleFrom(
                    backgroundColor: _section == section
                        ? DakhlTokens.soft
                        : null,
                  ),
                  child: Text(switch (section) {
                    _SettingsSection.restaurant => _l10n.settingsTabRestaurant,
                    _SettingsSection.workflow => _l10n.settingsTabWorkflow,
                    _SettingsSection.language => _l10n.languageReadoutLabel,
                    _SettingsSection.backups => _l10n.settingsTabBackups,
                    _SettingsSection.about => _l10n.settingsTabAbout,
                  }),
                ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: _section == _SettingsSection.backups
              ? widget.dataSurface
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: switch (_section) {
                    _SettingsSection.restaurant => _identity(),
                    _SettingsSection.workflow => _workflowSection(),
                    _SettingsSection.language => _languageSection(),
                    _ => _about(),
                  },
                ),
        ),
        if (_message != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Semantics(liveRegion: true, child: Text(_message!())),
          ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: DakhlPanel(
              child: Wrap(
                spacing: 12,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    _dirty || _newType.text.isNotEmpty
                        ? _l10n.settingsUnsavedStatus
                        : _l10n.settingsSavedStatus,
                  ),
                  DakhlButton(
                    key: const Key('settings-save'),
                    label: _l10n.actionSaveChanges,
                    busy: _busy,
                    kind: DakhlButtonKind.primary,
                    onPressed: !_dirty || _busy || _unknown ? null : _save,
                  ),
                  DakhlButton(
                    label: _l10n.settingsDiscardEdits,
                    onPressed:
                        (!_dirty && _newType.text.isEmpty) || _busy || _unknown
                        ? null
                        : _discard,
                  ),
                  if (_unknown)
                    DakhlButton(
                      label: _l10n.actionReverify,
                      onPressed: _busy
                          ? null
                          : () async {
                              final result =
                                  await (widget.onReconcile?.call() ??
                                      widget.portableController?.reconcile() ??
                                      widget.controller!.repository
                                          .reconcile());
                              if (mounted) {
                                setState(() {
                                  _message = () => result is CapabilitySuccess
                                      ? _l10n.settingsReconcileReopen
                                      : _l10n.settingsReconcileFailed;
                                });
                              }
                            },
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
  @override
  void dispose() {
    widget.portableController?.removeListener(_external);
    _name.dispose();
    _contact.dispose();
    _footer.dispose();
    _newType.dispose();
    super.dispose();
  }
}

enum _SettingsSection { restaurant, workflow, language, backups, about }

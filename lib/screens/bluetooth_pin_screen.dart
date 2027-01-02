import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../helpers/snack_bar_builder.dart';
import '../l10n/l10n.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/reboot_to_apply_card.dart';
import '../widgets/settings_reveal.dart';
import '../widgets/unsaved_changes_guard.dart';

/// The PIN a phone is asked for when it pairs with the radio.
class BluetoothPinScreen extends StatefulWidget {
  const BluetoothPinScreen({super.key});

  @override
  State<BluetoothPinScreen> createState() => _BluetoothPinScreenState();
}

class _BluetoothPinScreenState extends State<BluetoothPinScreen> {
  final _page = GlobalKey<SaveToRadioPageState>();
  late final TextEditingController _controller;

  /// The PIN saved on the radio, 0 when it has none.
  late int _savedPin;
  late bool _fixed;
  bool _obscured = true;
  bool _rebootNeeded = false;

  @override
  void initState() {
    super.initState();
    _savedPin = context.read<MeshCoreConnector>().blePin ?? 0;
    _fixed = _savedPin != 0;
    _controller = TextEditingController(
      text: _fixed ? '$_savedPin'.padLeft(6, '0') : '',
    )..addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// The PIN to save, 0 for none, or null while the field is empty.
  int? get _pin => _fixed ? int.tryParse(_controller.text) : 0;

  bool get _valid {
    final pin = _pin;
    return pin == 0
        ? !_fixed
        : pin != null && pin >= minDevicePin && pin <= maxDevicePin;
  }

  Future<bool> _save() async {
    final pin = _pin!;
    await context.read<MeshCoreConnector>().setDevicePin(pin);
    if (!mounted) return true;
    setState(() {
      _savedPin = pin;
      _rebootNeeded = true;
    });
    showDismissibleSnackBar(context, content: Text(context.l10n.blePin_saved));
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SaveToRadioPage(
      key: _page,
      title: l10n.deviceInfo_blePin,
      hasChanges: _pin != _savedPin,
      canSave: _valid,
      onSave: _save,
      children: [
        const SizedBox(height: 8),
        if (_rebootNeeded)
          RebootToApplyCard(
            onRebooted: () => setState(() => _rebootNeeded = false),
          ),
        MeshInfoCard(l10n.blePin_info),
        const SizedBox(height: 8),
        MeshCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.pin_outlined),
                title: Text(l10n.blePin_fixed),
                subtitle: Text(
                  _fixed
                      ? l10n.blePin_fixedOnSubtitle
                      : l10n.blePin_fixedOffSubtitle,
                ),
                value: _fixed,
                onChanged: (value) => setState(() => _fixed = value),
              ),
              SettingsReveal(
                visible: _fixed,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: _pinField(context),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        MeshInfoCard(l10n.blePin_pairingInfo),
        const SizedBox(height: 8),
        MeshInfoCard(l10n.blePin_forgottenInfo),
      ],
    );
  }

  Widget _pinField(BuildContext context) {
    final l10n = context.l10n;
    final text = _controller.text;
    return TextField(
      controller: _controller,
      obscureText: _obscured,
      autocorrect: false,
      enableSuggestions: false,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(6),
      ],
      onSubmitted: (_) => _page.currentState?.save(),
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
      decoration: InputDecoration(
        labelText: l10n.blePin_field,
        helperText: l10n.blePin_rule,
        helperMaxLines: 3,
        // Six digits typed and still not valid, or it can't become valid.
        errorText: !_valid && (text.length == 6 || text.startsWith('0'))
            ? l10n.blePin_rule
            : null,
        errorMaxLines: 3,
        suffixIcon: IconButton(
          tooltip: _obscured
              ? l10n.deviceInfo_showPin
              : l10n.deviceInfo_hidePin,
          icon: Icon(
            _obscured
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
          ),
          onPressed: () => setState(() => _obscured = !_obscured),
        ),
      ),
    );
  }
}

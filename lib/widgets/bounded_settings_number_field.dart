import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BoundedSettingsNumberField extends StatefulWidget {
  const BoundedSettingsNumberField({
    super.key,
    required this.value,
    required this.normalize,
    required this.onChanged,
    this.suffixText,
  });

  final int? value;
  final int Function(int) normalize;
  final ValueChanged<int> onChanged;
  final String? suffixText;

  @override
  State<BoundedSettingsNumberField> createState() => _BoundedSettingsNumberFieldState();
}

class _BoundedSettingsNumberFieldState extends State<BoundedSettingsNumberField> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.value?.toString() ?? '',
  );
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    if (!_focusNode.hasFocus) {
      _commit();
    }
  }

  @override
  void didUpdateWidget(BoundedSettingsNumberField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value && !_focusNode.hasFocus) {
      _controller.text = widget.value?.toString() ?? '';
    }
  }

  @override
  void dispose() {
    // Detach first: disposing a focused node reports the focus loss, and the
    // handler would reach for a controller that is already gone.
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  /// An empty or unparsable box falls back to the stored value rather than to
  /// the default, so clearing it and tapping away cannot silently reset the
  /// setting.
  void _commit() {
    final parsed = int.tryParse(_controller.text.trim());
    final resolved = parsed == null
        ? widget.value
        : widget.normalize(parsed);
    final text = resolved?.toString() ?? '';
    if (_controller.text != text) {
      _controller.text = text;
    }
    if (resolved != null && resolved != widget.value) {
      widget.onChanged(resolved);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      focusNode: _focusNode,
      textAlign: TextAlign.center,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(3),
      ],
      decoration: InputDecoration(
        isDense: true,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
        suffixText: widget.suffixText,
      ),
      onSubmitted: (_) => _focusNode.unfocus(),
      onTapOutside: (_) => _focusNode.unfocus(),
    );
  }
}

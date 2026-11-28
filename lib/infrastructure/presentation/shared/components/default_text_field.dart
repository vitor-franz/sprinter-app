// TODO: migrate to package:material_ui once the Flutter 3.47+ deprecation is handled.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Text field with the app's default style, optionally for passwords.
class DefaultTextField extends StatefulWidget {
  /// Standard constructor.
  const DefaultTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    this.isPassword = false,
    this.focusNode,
    this.textInputAction,
    this.autofillHints,
    this.onSubmitted,
  });

  /// Controller of the field's text, owned by the screen state.
  final TextEditingController controller;

  /// Label shown inside the field.
  final String label;

  /// Icon shown at the start of the field.
  final IconData icon;

  /// When true, the text is hidden and a show/hide toggle is shown.
  final bool isPassword;

  /// Focus node of the field, owned by the screen state.
  final FocusNode? focusNode;

  /// Keyboard action button (e.g. [TextInputAction.next] moves to the next field).
  final TextInputAction? textInputAction;

  /// Hints for the phone's password manager (e.g. [AutofillHints.password]).
  final Iterable<String>? autofillHints;

  /// Called when the user presses the keyboard action button.
  final ValueChanged<String>? onSubmitted;

  @override
  State<DefaultTextField> createState() => _DefaultTextFieldState();
}

class _DefaultTextFieldState extends State<DefaultTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return TextFormField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      autofillHints: widget.autofillHints,
      onFieldSubmitted: widget.onSubmitted,
      textInputAction: widget.textInputAction,
      obscureText: widget.isPassword && _obscureText,
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle: TextStyle(color: colorScheme.onSurface.withValues(alpha: 0.7)),
        prefixIcon: Icon(widget.icon, color: colorScheme.primary),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() => _obscureText = !_obscureText);
                },
                icon: Icon(
                  _obscureText
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              )
            : null,
        filled: true,
        fillColor: colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.secondary),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.secondary.withValues(alpha: 0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
      ),
    );
  }
}

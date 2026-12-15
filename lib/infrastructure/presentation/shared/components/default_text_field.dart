import 'package:material_ui/material_ui.dart';

/// Text field with the app's default style, optionally for passwords: a small
/// uppercase label over an underlined input.
class DefaultTextField extends StatefulWidget {
  /// Standard constructor.
  const DefaultTextField({
    super.key,
    required this.controller,
    required this.label,
    this.icon,
    this.hint,
    this.isPassword = false,
    this.focusNode,
    this.textInputAction,
    this.autofillHints,
    this.onSubmitted,
  });

  /// Controller of the field's text, owned by the screen state.
  final TextEditingController controller;

  /// Label shown above the field.
  final String label;

  /// Optional icon shown at the start of the field.
  final IconData? icon;

  /// Placeholder shown inside the field while it is empty.
  final String? hint;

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

    final iconColor = WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.focused)) {
        return colorScheme.tertiary;
      }

      return colorScheme.onSurfaceVariant;
    });

    return Column(
      crossAxisAlignment: .start,
      children: [
        ExcludeSemantics(
          child: Text(
            widget.label.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              fontWeight: .w600,
              letterSpacing: 1.3,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        Semantics(
          label: widget.label,
          child: TextFormField(
            controller: widget.controller,
            focusNode: widget.focusNode,
            autofillHints: widget.autofillHints,
            onFieldSubmitted: widget.onSubmitted,
            textInputAction: widget.textInputAction,
            obscureText: widget.isPassword && _obscureText,
            cursorColor: colorScheme.tertiary,
            style: TextStyle(
              fontSize: 16,
              fontWeight: .w500,
              color: colorScheme.onSurface,
            ),
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: TextStyle(
                fontSize: 16,
                fontWeight: .w400,
                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.75),
              ),
              prefixIcon: widget.icon != null
                  ? Icon(widget.icon, size: 20)
                  : null,
              prefixIconColor: iconColor,
              suffixIcon: widget.isPassword
                  ? IconButton(
                      onPressed: () {
                        setState(() => _obscureText = !_obscureText);
                      },
                      icon: Icon(
                        _obscureText
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        size: 20,
                        color: _obscureText
                            ? colorScheme.onSurfaceVariant
                            : colorScheme.tertiary,
                      ),
                    )
                  : null,
              contentPadding: const .symmetric(vertical: 12),
              border: UnderlineInputBorder(
                borderSide: BorderSide(color: colorScheme.outline, width: 1.5),
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: colorScheme.outline, width: 1.5),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: colorScheme.tertiary, width: 2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

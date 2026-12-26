import 'package:material_ui/material_ui.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_contour_lines.dart';
import 'package:sprinter/infrastructure/presentation/theme.dart';

/// Page layout shared by the authentication screens: contour lines, wordmark,
/// title and subtitle, the screen's form, and a footer pinned to the bottom.
class AuthenticationLayout extends StatelessWidget {
  /// Standard constructor.
  const AuthenticationLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.form,
    required this.footer,
  });

  /// Headline of the screen.
  final String title;

  /// Text under the title explaining what the screen is for.
  final String subtitle;

  /// The screen's fields and main button.
  final Widget form;

  /// Shown at the bottom of the screen (e.g. the login/register redirect).
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: -60,
              right: -150,
              child: DefaultContourLines(
                lineColor: colorScheme.primary,
                dotColor: colorScheme.tertiary,
              ),
            ),
            CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: const .fromLTRB(28, 24, 28, 24),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.eco_outlined,
                              size: 22,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Sprinter',
                              style: TextStyle(
                                fontFamily: headingFontFamily,
                                fontSize: 20,
                                fontWeight: .w600,
                                fontStyle: .italic,
                                color: colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 64),
                        Text(
                          title,
                          style: TextStyle(
                            fontFamily: headingFontFamily,
                            fontSize: 44,
                            fontWeight: .w400,
                            height: 1.05,
                            letterSpacing: -0.9,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.55,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 32),
                        form,
                        const Spacer(),
                        const SizedBox(height: 24),
                        footer,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sprinter/infrastructure/presentation/app_state.dart';
import 'package:sprinter/infrastructure/presentation/features/home/home_state.dart';
import 'package:sprinter/infrastructure/presentation/routes.dart';
import 'package:sprinter/infrastructure/presentation/theme.dart';
import 'package:sprinter/l10n/app_localizations.dart';

/// Top of the home: a greeting for the time of day with the user's first name,
/// the leaves balance and the profile avatar.
class HomeHeader extends StatelessWidget {
  /// Standard constructor.
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final user = context.select<AppState, _HeaderUser?>((state) {
      final user = state.user;
      if (user == null) {
        return null;
      }
      return (firstName: _firstName(user.name), imageURL: user.imageURL);
    });

    final greeting = _greeting(l10n, DateTime.now().hour);
    final nameStyle = TextStyle(
      fontFamily: headingFontFamily,
      fontSize: 24,
      fontWeight: .w600,
      height: 1.1,
      color: colorScheme.onSurface,
    );

    return Row(
      children: [
        Expanded(
          // Without a user (not logged in), the greeting takes the name's place.
          child: user == null
              ? Text(greeting, style: nameStyle)
              : Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      '$greeting,',
                      style: TextStyle(
                        fontSize: 13,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      user.firstName,
                      style: nameStyle,
                      maxLines: 1,
                      overflow: .ellipsis,
                    ),
                  ],
                ),
        ),

        const SizedBox(width: 12),

        _LeavesBalance(
          count: context.select<HomeState, int>((state) => state.leavesBalance),
        ),

        const SizedBox(width: 10),

        _ProfileAvatar(
          initial: user?.firstName.characters.firstOrNull?.toUpperCase(),
          imageURL: user?.imageURL,
        ),
      ],
    );
  }

  String _firstName(String name) {
    return name.trim().split(RegExp(r'\s+')).first;
  }

  String _greeting(AppLocalizations l10n, int hour) {
    if (hour >= 5 && hour < 12) {
      return l10n.greetingMorning;
    }
    if (hour >= 12 && hour < 18) {
      return l10n.greetingAfternoon;
    }
    return l10n.greetingEvening;
  }
}

typedef _HeaderUser = ({String firstName, String? imageURL});

class _LeavesBalance extends StatelessWidget {
  const _LeavesBalance({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      height: 36,
      padding: const .symmetric(horizontal: 12),
      decoration: ShapeDecoration(
        color: colorScheme.tertiaryContainer,
        shape: const StadiumBorder(),
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          Icon(Icons.eco_outlined, size: 16, color: colorScheme.tertiary),
          const SizedBox(width: 6),
          Text(
            l10n.leavesBalance(count),
            style: TextStyle(
              fontSize: 14,
              fontWeight: .w600,
              color: colorScheme.onTertiaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({required this.initial, required this.imageURL});

  /// First letter of the user's name; null shows a person icon.
  final String? initial;

  /// The user's profile picture, shown over the initial when set.
  final String? imageURL;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final imageURL = this.imageURL;
    final initial = this.initial;

    return Semantics(
      button: true,
      label: l10n.navProfile,
      excludeSemantics: true,
      child: InkWell(
        onTap: () => context.go(AppRoutes.profile),
        customBorder: const CircleBorder(),
        child: CircleAvatar(
          radius: 20,
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          foregroundImage: imageURL == null ? null : NetworkImage(imageURL),
          child: initial == null
              ? const Icon(Icons.person_outline_rounded, size: 20)
              : Text(
                  initial,
                  style: const TextStyle(fontSize: 15, fontWeight: .w600),
                ),
        ),
      ),
    );
  }
}

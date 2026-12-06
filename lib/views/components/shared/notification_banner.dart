import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../model/app_colors.dart';
import '../../../model/app_constants.dart';
import '../../../model/app_themes.dart';
import 'app_theme_of.dart';
import 'rounded_button.dart';

/// The colours of the status banner and the toasts that share its voice. On
/// a dark theme that is deep ochre lettered in white and pale gold; on a
/// light one the same amber lifted to honey and lettered in deep brown, which
/// sits above a pale wash where the ochre sat on it like a stain.
class NotificationBannerColors {
  const NotificationBannerColors._({
    required this.gradient,
    required this.toastGradient,
    required this.background,
    required this.border,
    required this.destructiveBorder,
    required this.title,
    required this.body,
    required this.highlight,
    required this.icon,
    required this.shadow,
    required this.actionBackground,
    required this.actionBorder,
    required this.actionText,
  });

  static NotificationBannerColors of(AppTheme theme) =>
      theme.isLight ? _light : _dark;

  static const _dark = NotificationBannerColors._(
    gradient: AppColors.notificationBannerGradient,
    toastGradient: AppColors.notificationToastGradient,
    background: AppColors.notificationBannerBackground,
    border: AppColors.notificationBannerBorderSoft,
    destructiveBorder: AppColors.notificationBannerDestructiveBorder,
    title: AppColors.notificationBannerTitle,
    body: AppColors.overlayForeground,
    highlight: AppColors.notificationBannerHighlightText,
    icon: AppColors.white,
    shadow: AppColors.notificationBannerShadow,
    actionBackground: AppColors.notificationBannerActionBackground,
    actionBorder: AppColors.notificationBannerActionBorder,
    actionText: AppColors.notificationBannerActionText,
  );

  static const _light = NotificationBannerColors._(
    gradient: AppColors.notificationBannerLightGradient,
    toastGradient: AppColors.notificationToastLightGradient,
    background: AppColors.notificationBannerLightBackground,
    border: AppColors.notificationBannerLightBorder,
    destructiveBorder: AppColors.notificationBannerLightDestructiveBorder,
    title: AppColors.notificationBannerLightTitle,
    body: AppColors.notificationBannerLightBody,
    highlight: AppColors.notificationBannerLightTitle,
    icon: AppColors.notificationBannerLightTitle,
    shadow: AppColors.notificationBannerLightShadow,
    actionBackground: AppColors.notificationBannerLightActionBackground,
    actionBorder: AppColors.notificationBannerLightActionBorder,
    actionText: AppColors.notificationBannerLightTitle,
  );

  /// The banner's fill.
  final LinearGradient gradient;

  /// The same fill at [AppConstants.overlayOpacity], for a toast.
  final LinearGradient toastGradient;

  /// The fill as one flat colour, the middle of [gradient].
  final Color background;
  final Color border;
  final Color destructiveBorder;
  final Color title;

  /// The second line, and the text of a one-line toast.
  final Color body;

  /// Text that has to stand out on the flat [background].
  final Color highlight;

  /// The leading icon or spinner.
  final Color icon;
  final Color shadow;
  final Color actionBackground;
  final Color actionBorder;
  final Color actionText;
}

/// The app's floating status banner: network state, pause countdowns, LAN
/// notices, purchase results, editor confirmations.
///
/// Five screens used to build this from the same recipe by hand, which is how
/// the banner shown while connecting stayed on a flat fill after every other
/// copy had been given a gradient. The recipe now lives here once.
///
/// The caller supplies the leading widget (an icon, or a spinner while
/// something is in flight), the title, and optionally a body and action
/// buttons. A banner with neither body nor actions centres its row; anything
/// taller aligns to the top and nudges the leading widget down to sit on the
/// title's baseline.
class NotificationBanner extends StatelessWidget {
  const NotificationBanner({
    super.key,
    required this.leading,
    required this.title,
    this.body,
    this.actions = const <Widget>[],
    this.destructive = false,
  });

  final Widget leading;
  final String title;

  /// Second line, usually a [Text] or a self-ticking countdown. Null for a
  /// one-line banner.
  final Widget? body;

  /// Buttons under the body, laid out in one row of equal shares. Build them
  /// with [NotificationBannerAction] so they carry the banner's palette.
  final List<Widget> actions;

  /// Turns the border red. The fill stays the same on purpose: the banner is
  /// one voice, and the border is what separates a warning from a notice.
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final colors = NotificationBannerColors.of(appThemeOf(context));
    final tall = body != null || actions.isNotEmpty;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: colors.gradient,
            borderRadius: const BorderRadius.all(Radius.circular(14)),
            border: Border.all(
              color: destructive ? colors.destructiveBorder : colors.border,
            ),
            boxShadow: [
              BoxShadow(
                color: colors.shadow,
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              crossAxisAlignment: tall
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: [
                tall
                    ? Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: leading,
                      )
                    : leading,
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: colors.title,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (body != null) ...[
                        const SizedBox(height: 2),
                        // The body is lettered by the caller; it takes its
                        // colour from here so it follows the theme.
                        DefaultTextStyle.merge(
                          style: TextStyle(color: colors.body),
                          child: body!,
                        ),
                      ],
                      if (actions.isNotEmpty) ...[
                        const SizedBox(height: AppConstants.sectionGapS),
                        Row(
                          children: [
                            for (var i = 0; i < actions.length; i++) ...[
                              if (i > 0) const SizedBox(width: 8),
                              Expanded(child: actions[i]),
                            ],
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A button for [NotificationBanner.actions], in the banner's own palette.
class NotificationBannerAction extends StatelessWidget {
  const NotificationBannerAction({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = NotificationBannerColors.of(appThemeOf(context));
    return RoundedButton(
      label,
      height: 40,
      fontSize: AppConstants.buttonFontSize,
      backgroundColor: colors.actionBackground,
      borderColor: colors.actionBorder,
      textColor: colors.actionText,
      onPressed: onPressed,
    );
  }
}

/// The slide-and-fade the banner uses when its message changes.
///
/// Give [child] a [Key] that identifies the message (and nothing that ticks,
/// or the banner re-animates every second); pass a [SizedBox.shrink] when
/// there is nothing to show.
class NotificationBannerSwitcher extends StatelessWidget {
  const NotificationBannerSwitcher({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 260),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) {
        final slide = Tween<Offset>(
          begin: const Offset(0, -0.18),
          end: Offset.zero,
        ).animate(animation);
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: slide, child: child),
        );
      },
      child: child,
    );
  }
}

/// The leading icon shared by the notice and warning banners.
class NotificationBannerIcon extends StatelessWidget {
  const NotificationBannerIcon({super.key, required this.destructive});

  final bool destructive;

  @override
  Widget build(BuildContext context) {
    return Icon(
      destructive
          ? CupertinoIcons.exclamationmark_circle_fill
          : CupertinoIcons.info_circle_fill,
      size: 16,
      color: NotificationBannerColors.of(appThemeOf(context)).icon,
    );
  }
}

/// The leading spinner shown while the thing the banner reports is in flight.
class NotificationBannerSpinner extends StatelessWidget {
  const NotificationBannerSpinner({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoActivityIndicator(
      color: NotificationBannerColors.of(appThemeOf(context)).icon,
      radius: 8,
    );
  }
}

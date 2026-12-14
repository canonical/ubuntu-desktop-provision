/// The system appearance style.
enum AppearanceStyle {
  /// GNOME's default style: apps choose their own light or dark preference.
  defaultStyle,

  /// Force the dark style.
  dark,
}

/// The accent colors exposed by GNOME's `org.gnome.desktop.interface`
/// `accent-color` key.
enum AppearanceAccent {
  blue('blue'),
  teal('prussiangreen'),
  green('olive'),
  yellow('yellow'),
  orange(null),
  red('red'),
  pink('magenta'),
  purple('purple'),
  slate('sage'),
  brown('wartybrown');

  const AppearanceAccent(this.themeSuffix);

  /// The Yaru GTK and icon theme suffix, or null when the default theme
  /// has no suffix.
  final String? themeSuffix;
}

/// The current system appearance.
typedef AppearanceSettings = ({AppearanceStyle style, String? accent});

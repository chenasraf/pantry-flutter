// Every reference here is to the `flutter/material.dart` and `flutter/cupertino.dart`
// types that dependencies such as flutter_quill and flutter_markdown_plus are
// still built on, so each one is deprecated by design.
// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart' as legacy;
import 'package:flutter/material.dart' as legacy;
import 'package:flutter_localizations/flutter_localizations.dart' as legacy;
import 'package:material_ui/material_ui.dart';

/// Hands the app's theme and localizations to dependencies that still use
/// `package:flutter/material.dart`, whose `Theme` and `MaterialLocalizations`
/// are different types from `material_ui`'s and can't see the app's own.
class LegacyMaterialBridge extends StatelessWidget {
  final Widget child;

  const LegacyMaterialBridge({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MaterialUiCompatibilityBridge(
      delegates: _legacyDelegates,
      child: child,
    );
  }
}

/// The `flutter/material.dart` theme a [LegacyMaterialBridge] hands down, for
/// APIs of those dependencies that take a theme as an argument.
legacy.ThemeData legacyThemeOf(BuildContext context) =>
    legacy.Theme.of(context);

// The legacy delegates ship Norwegian only as Bokmål; without a fallback a
// legacy widget reading MaterialLocalizations under `nn` finds none and throws.
const _legacyDelegates = <LocalizationsDelegate<dynamic>>[
  _NnAsNbDelegate<legacy.MaterialLocalizations>(
    legacy.GlobalMaterialLocalizations.delegate,
  ),
  _NnAsNbDelegate<legacy.CupertinoLocalizations>(
    legacy.GlobalCupertinoLocalizations.delegate,
  ),
  legacy.GlobalMaterialLocalizations.delegate,
  legacy.GlobalCupertinoLocalizations.delegate,
  legacy.GlobalWidgetsLocalizations.delegate,
];

class _NnAsNbDelegate<T> extends LocalizationsDelegate<T> {
  final LocalizationsDelegate<T> nb;

  const _NnAsNbDelegate(this.nb);

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'nn';

  @override
  Future<T> load(Locale locale) => nb.load(const Locale('nb'));

  @override
  bool shouldReload(_NnAsNbDelegate<T> old) => false;
}

/// Used to annotate an enum in order to build an extension
/// providing Boolean getters.
/// ```
/// // Usage
/// @AddEnumHelper()
/// enum Mode{dark, light}
/// ```
/// ---
///
/// The generated extension will contain the following getters:
/// ```
/// import 'package:sample/src/enum/mode.dart';
/// extension ModeHelper on Mode{
///  /// Returns `true` if `this` is `Mode.dark`,
///  /// and `false` otherwise.
///  bool get isDark => this == Mode.dark;
///
///  /// Returns `true` if `this` is `Mode.light`,
///  /// and `false` otherwise.
///  bool get isLight => this == Mode.light;
/// }
///
/// ```
class const AddEnumHelper() {}

/// Used to annotate an enum in order to build an extension
/// providing Boolean getters.
/// ```
/// // Usage
/// @addEnumHelper
/// enum Mode{dark, light}
/// ```
/// ---
///
/// The generated extension will contain the following getters:
/// ```
/// import 'package:sample/src/enum/mode.dart';
/// extension ModeHelper on Mode{
///  /// Returns `true` if `this` is `Mode.dark`,
///  /// and `false` otherwise.
///  bool get isDark => this == Mode.dark;
///
///  /// Returns `true` if `this` is `Mode.light`,
///  /// and `false` otherwise.
///  bool get isLight => this == Mode.light;
/// }
///
/// ```
const addEnumHelper = AddEnumHelper();

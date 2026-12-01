# Enum Helper Example

Consider the following annotated enumeration located at `src/enum/mode.dart`:
```Dart
@addEnumHelper
enum Mode{dark, light}
```
The build a helper extension using [`enum_helper_builder`][enum_helper_builder]
use:
```
$ dart run build_runner build --verbose
```
For each annotated enumeration the builder generates a separate file
containing an extension that provides Boolean getters. For the example
above the generated file is
`lib/src/extension/mode_helper.dart` and contains the extension:
```Dart
import 'package:sample/src/enum/mode.dart';
extension ModeHelper on Mode{
  /// Returns `true` if `this` is `Mode.dark`,
  /// and `false` otherwise.
  bool get isDark => this == Mode.dark;

  /// Returns `true` if `this` is `Mode.light`,
  /// and `false` otherwise.
  bool get isLight => this == Mode.light;
}
```

To configure the builder see [ReadMe]. 

[enum_helper_builder]: https://pub.dev/packages/enum_helper_builder

[Readme]: https://github.com/simphotonics/enum_helper/blob/main/enum_helper_annotation/README.md
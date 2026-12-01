# Enum Helper

## Motivation

Consider the following enumeration:
```Dart
enum Mode{dark, light}
```
To make code that uses and enum shorter and easier to read, I often find myself converting the enum above to an "enhanced enum" by adding the following getters:
```Dart
enum Mode{
  dark,
  light;
  bool get isLight => this == Mode.light;
  bool get isDark => this == Mode.dark;
}
```
When dealing with many enumerations or enumerations with many values this
task quickly becomes tedious and is better delegated to a builder.


## Usage

Add [`enum_helper_annotation`][enum_helper_annotation] as a dependency
in your `pubspec.yaml` file. The package provides
the class `AddEnumHelper` and the constant `addEnumHelper` which can used to
annotate enumerations:
```Dart
@addEnumHelper
enum Mode{dark, light}
```

The build process is initiated using the command:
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

By default, generated files are written to the folder: `src/extension`, but
this can be configured (see next section).

## Builder Setup

The make the builder available add
the package [enum_helper_builder][enum_helper_builder] as a `dev`
dependency in your `pubspec.yaml` file.

To customize builder options copy the file [`build.yaml`][build.yaml]
to the root folder of
your project. For completion it is listed below:
```Yaml
targets:
  $default:
    builders:
      enum_helper_builder|enum_helper_builder:
        enabled: true
        options:
          input_files: 'lib/src/enum/*.dart'
          output_files: 'lib/src/extension/(*)_helper.dart'
          header: '' # Added below the "DO NOT MODIFY ..." message.
          footer: '' # Added at the bottom of the file.
          root: ''

```

## Tips and Tricks
* By default the folder `lib/src/enum` is searched for annotated enumerations.
  To change this modify the entry: `input_files` in your copy of
  [`build.yaml`][build.yaml].

* The generated extension contains a package import referencing the enum. If
your project uses the lint: `prefer_relative_imports`, you can specify the
line: `// ignore_for_file: prefer_relative_imports;`
as header to silence
possible warnings.


## Features and bugs
Please file feature requests and bugs at the [issue tracker].

[issue tracker]: https://github.com/simphotonics/enum_helper/issues

[builder]: https://github.com/dart-lang/build

[build.yaml]: https://github.com/simphotonics/enum_helper/blob/main/enum_helper_annotation/lib/src/yaml/build.yaml

[enum_helper_annotation]: https://pub.dev/packages/enum_helper_annotation

[enum_helper_builder]: https://pub.dev/packages/enum_helper_builder

import 'package:build/build.dart';
import 'package:merging_builder/merging_builder.dart';

import 'src/generator/enum_helper_generator.dart';

/// Defines a standalone builder.
Builder enumHelperBuilder(BuilderOptions options) {
  final defaultOptions = BuilderOptions({
    'input_files': 'lib/enum/*.dart',
    'output_files': 'lib/extension/(*)_helper.dart',
    'header': '',
    'footer': '',
    'root': '',
  });

  // Apply the options the user set in the build.yaml file.
  final userOptions = defaultOptions.overrideWith(options);
  return StandaloneBuilder(
    generator: EnumHelperGenerator(),
    inputFiles: userOptions.config['input_files'],
    outputFiles: userOptions.config['output_files'],
    header: userOptions.config['header'],
    footer: userOptions.config['footer'],
    root: userOptions.config['root'],
  );
}

import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:test/test.dart';
import 'package:enum_helper_builder/builder.dart';

void main() {
  test('generates expected Dart code', () async {
    await testBuilder(
      enumHelperBuilder(BuilderOptions.empty),
      {
        'test_package|lib/src/enum/status.dart': '''import 'package:enum_helper_annotation/enum_helper_annotation.dart';
        @AddEnumHelper()
        enum Status{off, on}
        ''',
      },
      outputs: {
        'test_package|lib/src/extension/status_helper.dart': contains('hello'),
      },
      verbose: true,
    );
  });
}

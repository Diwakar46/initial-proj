import 'dart:io';
import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  final runBuildRunner = context.vars['run_build_runner'] as bool;

  if (runBuildRunner) {
    final progress = context.logger.progress('Running build_runner...');
    final result = await Process.run(
      'dart',
      ['run', 'build_runner', 'build', '--delete-conflicting-outputs'],
    );
    if (result.exitCode == 0) {
      progress.complete('build_runner completed successfully.');
    } else {
      progress.fail('build_runner failed:\n${result.stderr}');
    }
  }
}

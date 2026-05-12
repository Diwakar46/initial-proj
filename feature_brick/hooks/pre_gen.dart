import 'package:mason/mason.dart';

void run(HookContext context) {
  final stateManagement = context.vars['state_management'] as String;
  context.vars = {
    ...context.vars,
    'is_bloc': stateManagement == 'bloc',
    'is_cubit': stateManagement == 'cubit',
  };
}

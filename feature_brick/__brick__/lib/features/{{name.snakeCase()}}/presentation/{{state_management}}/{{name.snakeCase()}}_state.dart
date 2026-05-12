{{#is_bloc}}
part of '{{name.snakeCase()}}_bloc.dart';
{{/is_bloc}}
{{#is_cubit}}
part of '{{name.snakeCase()}}_cubit.dart';
{{/is_cubit}}

@freezed
class {{name.pascalCase()}}State with _${{name.pascalCase()}}State {
  const factory {{name.pascalCase()}}State.initial() = _Initial;
  const factory {{name.pascalCase()}}State.loading() = _Loading;
  const factory {{name.pascalCase()}}State.failure({required String message}) = _Failure;
  const factory {{name.pascalCase()}}State.success() = _Success;
}

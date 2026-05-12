{{#is_bloc}}
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:initial_proj/features/{{name.snakeCase()}}/domain/i_{{name.snakeCase()}}_controller/i_{{name.snakeCase()}}_controller.dart';
import 'package:injectable/injectable.dart';

part '{{name.snakeCase()}}_bloc.freezed.dart';
part '{{name.snakeCase()}}_event.dart';
part '{{name.snakeCase()}}_state.dart';

@injectable
class {{name.pascalCase()}}Bloc extends Bloc<{{name.pascalCase()}}Event, {{name.pascalCase()}}State> {
  final I{{name.pascalCase()}}Controller _controller;

  {{name.pascalCase()}}Bloc(this._controller) : super(const {{name.pascalCase()}}State.initial()) {
    on<{{name.pascalCase()}}Event>((event, emit) async {
      event.whenOrNull(
        started: () {},
      );
    });
  }
}
{{/is_bloc}}
{{#is_cubit}}
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:initial_proj/features/{{name.snakeCase()}}/domain/i_{{name.snakeCase()}}_controller/i_{{name.snakeCase()}}_controller.dart';
import 'package:injectable/injectable.dart';

part '{{name.snakeCase()}}_cubit.freezed.dart';
part '{{name.snakeCase()}}_state.dart';

@injectable
class {{name.pascalCase()}}Cubit extends Cubit<{{name.pascalCase()}}State> {
  final I{{name.pascalCase()}}Controller _controller;

  {{name.pascalCase()}}Cubit(this._controller) : super(const {{name.pascalCase()}}State.initial());
}
{{/is_cubit}}

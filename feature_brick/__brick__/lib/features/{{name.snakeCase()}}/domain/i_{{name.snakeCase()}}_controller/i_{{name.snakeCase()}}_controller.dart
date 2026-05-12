import 'package:initial_proj/features/{{name.snakeCase()}}/domain/i_{{name.snakeCase()}}_repository/i_{{name.snakeCase()}}_repository.dart';
import 'package:injectable/injectable.dart';

abstract class I{{name.pascalCase()}}Controller {}

@Injectable(as: I{{name.pascalCase()}}Controller)
class {{name.pascalCase()}}Controller implements I{{name.pascalCase()}}Controller {
  final I{{name.pascalCase()}}Repository repository;

  {{name.pascalCase()}}Controller(this.repository);
}

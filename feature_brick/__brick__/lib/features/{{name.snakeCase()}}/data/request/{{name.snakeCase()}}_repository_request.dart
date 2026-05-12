import 'package:initial_proj/features/{{name.snakeCase()}}/domain/i_{{name.snakeCase()}}_repository/i_{{name.snakeCase()}}_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: I{{name.pascalCase()}}Repository)
class {{name.pascalCase()}}RepositoryRequest implements I{{name.pascalCase()}}Repository {}

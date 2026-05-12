import 'package:initial_proj/features/scanning/domain/i_scanning_repository/i_scanning_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: IScanningRepository)
class ScanningRepositoryRequest implements IScanningRepository {}

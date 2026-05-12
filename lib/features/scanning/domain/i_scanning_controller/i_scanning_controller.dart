import 'package:initial_proj/features/scanning/domain/i_scanning_repository/i_scanning_repository.dart';
import 'package:injectable/injectable.dart';

abstract class IScanningController {}

@Injectable(as: IScanningController)
class ScanningController implements IScanningController {
  final IScanningRepository repository;

  ScanningController(this.repository);
}

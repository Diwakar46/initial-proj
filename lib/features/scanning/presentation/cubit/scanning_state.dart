

part of 'scanning_cubit.dart';


@freezed
class ScanningState with _$ScanningState {
  const factory ScanningState.initial() = _Initial;
  const factory ScanningState.loading() = _Loading;
  const factory ScanningState.failure({required String message}) = _Failure;
  const factory ScanningState.success() = _Success;
}

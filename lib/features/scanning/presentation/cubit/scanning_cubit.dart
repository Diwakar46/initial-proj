

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:initial_proj/features/scanning/domain/i_scanning_controller/i_scanning_controller.dart';
import 'package:injectable/injectable.dart';

part 'scanning_cubit.freezed.dart';
part 'scanning_state.dart';

@injectable
class ScanningCubit extends Cubit<ScanningState> {
  final IScanningController _controller;

  ScanningCubit(this._controller) : super(const ScanningState.initial());
}


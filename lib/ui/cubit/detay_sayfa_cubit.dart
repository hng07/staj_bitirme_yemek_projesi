import 'package:flutter_bloc/flutter_bloc.dart';

class DetaySayfaCubit extends Cubit<int> {
  DetaySayfaCubit() : super(1);

  void adetArttir() {
    emit(state + 1);
  }

  void adetAzalt() {
    if (state > 1) {
      emit(state - 1);
    }
  }

  void adetSifirla() {
    emit(1);
  }
}

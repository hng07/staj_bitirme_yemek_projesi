import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yemek_projesi/data/entity/yemekler.dart';

class FavorilerSayfaCubit extends Cubit<List<Yemekler>> {
  FavorilerSayfaCubit() : super([]);

  void favoriEkle(Yemekler yemek) {
    final yeniListe = List<Yemekler>.from(state);
    if (!yeniListe.any((element) => element.yemek_id == yemek.yemek_id)) {
      yeniListe.add(yemek);
      emit(yeniListe);
    }
  }

  void favoriCikar(Yemekler yemek) {
    final yeniListe = List<Yemekler>.from(state)
      ..removeWhere((element) => element.yemek_id == yemek.yemek_id);
    emit(yeniListe);
  }

  void favorileriTemizle() {
    emit([]);
  }
}

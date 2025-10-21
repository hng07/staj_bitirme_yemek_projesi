import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yemek_projesi/data/entity/yemekler.dart';
import 'package:yemek_projesi/data/repo/yemeklerdao_repository.dart';

class AnasayfaCubit extends Cubit<List<Yemekler>> {
  AnasayfaCubit() : super([]);
  var yemekRepo = YemeklerDaoRepository();

  void yemekleriYukle() async {
    var liste = await yemekRepo.yemekleriYukle();
    emit(liste);
  }

  Future<void> aramaYap(String aramaKelimesi) async {
    if (aramaKelimesi.isEmpty) {
      yemekleriYukle();
    } else {
      var arananlar = await yemekRepo.yemekAra(aramaKelimesi);
      emit(arananlar);
    }
  }
}

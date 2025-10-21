import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yemek_projesi/data/entity/yemekler.dart';
import 'package:yemek_projesi/data/repo/yemeklerdao_repository.dart';

class SepetSayfaCubit extends Cubit<List<Yemekler>> {
  final YemeklerDaoRepository repo;
  final String kullaniciAdi;

  SepetSayfaCubit({required this.repo, required this.kullaniciAdi,}) : super([]) {sepettekileriYukle();}

  Future<void> sepettekileriYukle() async {
    try {
      final yemekler = await repo.sepettekiYemekleriGetir(kullaniciAdi);
      emit(yemekler);
    } catch (e) {
      emit([]);
    }
  }

  Future<void> yemekEkle(Yemekler yemek, int adet) async {
    bool basarili = await repo.sepeteYemekEkle(
      yemek.yemek_id.toString(),
      yemek.yemek_adi,
      yemek.yemek_fiyat,
      yemek.yemek_resim_adi,
      adet,
      kullaniciAdi,
    );
    if (basarili) {
      await sepettekileriYukle();
    }
  }

  Future<void> urunSil(Yemekler yemek) async {
    bool basarili = await repo.sepettenYemekSil(yemek.yemek_id.toString(), kullaniciAdi);
    if (basarili) {
      await sepettekileriYukle();
    }
  }

  double toplamFiyat() {
    return state.fold(0, (toplam, yemek) => toplam + yemek.yemek_fiyat.toDouble());
  }
}
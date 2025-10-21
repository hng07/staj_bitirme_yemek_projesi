import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:yemek_projesi/data/entity/yemekler.dart';
import 'package:yemek_projesi/data/entity/yemekler_cevap.dart';

class YemeklerDaoRepository{
  List<Yemekler> parseYemekler(String cevap) {
    return YemeklerCevap.fromJson(jsonDecode(cevap)).yemekler;
  }
  Future<List<Yemekler>> yemekleriYukle() async {
    var url ="http://kasimadalan.pe.hu/yemekler/tumYemekleriGetir.php";
    var cevap = await Dio().get(url);
    return parseYemekler(cevap.data.toString());
  }
  Future<List<Yemekler>> sepettekiYemekleriGetir(String kullaniciAdi) async {
    var url = "http://kasimadalan.pe.hu/yemekler/sepettekiYemekleriGetir.php";
    var veri = FormData.fromMap({"kullanici_adi": kullaniciAdi});
    var cevap = await Dio().post(url, data: veri);

    if (cevap.data.toString().contains("null")) {
      return [];
    }

    return parseYemekler(cevap.data.toString());
  }

  Future<bool> sepeteYemekEkle(String yemek_id, String yemek_adi, int yemek_fiyat, String yemek_resim_adi, int adet, String kullanici_adi) async {
    var url = "http://kasimadalan.pe.hu/yemekler/sepeteYemekEkle.php";
    var veri = {
      "yemek_id": yemek_id,
      "yemek_adi": yemek_adi,
      "yemek_fiyat": yemek_fiyat.toString(),
      "yemek_resim_adi": yemek_resim_adi,
      "yemek_siparis_adet": adet.toString(),
      "kullanici_adi": kullanici_adi,
    };

    var cevap = await Dio().post(url, data: FormData.fromMap(veri));
    return cevap.statusCode == 200;
  }

  Future<bool> sepettenYemekSil(String yemek_id, String kullanici_adi) async {
    var url = "http://kasimadalan.pe.hu/yemekler/sepettenYemekSil.php";
    var data = {
      "yemek_id": yemek_id,
      "kullanici_adi": kullanici_adi,
    };

    try {
      var response = await Dio().post(url, data: FormData.fromMap(data));
      return response.data.toString().contains("success");
    } catch (e) {
      print("Sepetten silme hatası: $e");
      return false;
    }
  }
  Future<List<Yemekler>> yemekAra(String aramaKelimesi) async {
    var yemekler = await yemekleriYukle();
    return yemekler
        .where((yemek) =>
        yemek.yemek_adi.toLowerCase().contains(aramaKelimesi.toLowerCase()))
        .toList();
  }


}
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yemek_projesi/data/entity/yemekler.dart';
import 'package:yemek_projesi/ui/cubit/sepet_sayfa_cubit.dart';

class SepetSayfa extends StatefulWidget {
  const SepetSayfa({super.key});

  @override
  State<SepetSayfa> createState() => _SepetSayfaState();
}

class _SepetSayfaState extends State<SepetSayfa> {
  @override
  void initState() {
    super.initState();
    context.read<SepetSayfaCubit>().sepettekileriYukle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Sepetim",
          style: TextStyle(color: Color(0xFF3f6205)),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Color(0xFF3f6205)),
      ),
      body: BlocBuilder<SepetSayfaCubit, List<Yemekler>>(
        builder: (context, sepetYemekleri) {
          if (sepetYemekleri.isEmpty) {
            return const Center(
              child: Text("Sepetiniz boş", style: TextStyle(fontSize: 18)),
            );
          }

          return ListView.builder(
            itemCount: sepetYemekleri.length,
            itemBuilder: (context, index) {
              var yemek = sepetYemekleri[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: ListTile(
                  leading: Image.network(
                    "http://kasimadalan.pe.hu/yemekler/resimler/${yemek.yemek_resim_adi}",
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(yemek.yemek_adi),
                  subtitle: Text("${yemek.yemek_fiyat} ₺"),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.shopping_cart, color: Color(0xFF3f6205)),
                      SizedBox(height: 4),
                      Text("1 adet"),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: BlocBuilder<SepetSayfaCubit, List<Yemekler>>(
        builder: (context, sepetYemekleri) {
          double toplam = context.read<SepetSayfaCubit>().toplamFiyat();

          return BottomAppBar(
            color: Colors.white,
            elevation: 8,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Toplam: ${toplam.toStringAsFixed(2)} ₺",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3f6205),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Siparişi tamamla işlemi burada yapılacak
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Siparişiniz alındı.")),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3f6205),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                    child: const Text(
                      "Siparişi Tamamla",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

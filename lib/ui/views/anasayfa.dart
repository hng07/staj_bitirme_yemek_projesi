import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yemek_projesi/data/entity/yemekler.dart';
import 'package:yemek_projesi/ui/cubit/anasayfa_cubit.dart';
import 'package:yemek_projesi/ui/cubit/favoriler_sayfa_cubit.dart';
import 'package:yemek_projesi/ui/cubit/sepet_sayfa_cubit.dart';
import 'package:yemek_projesi/ui/views/detay_sayfa.dart';
import 'package:yemek_projesi/ui/views/sepet_sayfa.dart';
import 'package:yemek_projesi/ui/views/favoriler_sayfa.dart';

class Anasayfa extends StatefulWidget {
  const Anasayfa({super.key});

  @override
  State<Anasayfa> createState() => _AnasayfaState();
}

class _AnasayfaState extends State<Anasayfa> {
  int adet = 1;
  @override
  void initState() {
    super.initState();
    context.read<AnasayfaCubit>().yemekleriYukle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "HNG CAFE",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Color(0xFF3f6205),
              ),
            ),
            const SizedBox(height: 4),
            SizedBox(
              height: 36,
              child: TextField(
                onChanged: (aramaKelimesi) {
                  context.read<AnasayfaCubit>().aramaYap(aramaKelimesi);
                },
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                  hintText: "Yemek ara...",
                  hintStyle: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(Icons.search, size: 20),
                ),
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
        toolbarHeight: 100,
        elevation: 0,
      ),
      body: BlocBuilder<AnasayfaCubit, List<Yemekler>>(
        builder: (context, yemeklerListesi) {
          if (yemeklerListesi.isNotEmpty) {
            return GridView.builder(
              itemCount: yemeklerListesi.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1 / 1.6,
              ),
              itemBuilder: (context, indeks) {
                var yemek = yemeklerListesi[indeks];
                bool favorideMi = context
                    .watch<FavorilerSayfaCubit>()
                    .state
                    .any((f) => f.yemek_id == yemek.yemek_id);
                return Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetaySayfa(
                              yemek: yemek,
                              fiyat: yemek.yemek_fiyat.toDouble(),
                            ),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              flex: 3,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.network(
                                  "http://kasimadalan.pe.hu/yemekler/resimler/${yemek.yemek_resim_adi}",
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                              child: Text(
                                yemek.yemek_adi,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF3f6205),
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                                vertical: 6.0,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "${yemek.yemek_fiyat} ₺",
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF3f6205),
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () async {
                                      try {
                                        await context.read<SepetSayfaCubit>().yemekEkle(yemek, adet);
                                        print("✅ ${yemek.yemek_adi} sepete eklendi");

                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text("${yemek.yemek_adi} sepete eklendi"),
                                            duration: const Duration(seconds: 2),
                                          ),
                                        );
                                      } catch (e) {
                                        print("❌ Sepete ekleme hatası: $e");
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text("Sepete eklenirken hata oluştu."),
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.zero,
                                      ),
                                      padding: const EdgeInsets.all(1),
                                      minimumSize: Size.zero,
                                    ),
                                    child: const Icon(Icons.add_box),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      right: 6,
                      top: 6,
                      child: IconButton(
                        icon: Icon(
                          favorideMi ? Icons.favorite : Icons.favorite_border,
                          color: favorideMi ? Colors.red : Colors.grey,
                        ),
                        onPressed: () {
                          var favoriCubit = context.read<FavorilerSayfaCubit>();
                          if (favorideMi) {
                            favoriCubit.favoriCikar(yemek);
                            print("${yemek.yemek_adi} favorilerden çıkarıldı");
                          } else {
                            favoriCubit.favoriEkle(yemek);
                            print("${yemek.yemek_adi} favorilere eklendi");
                          }
                          setState(() {});
                        },
                      ),
                    ),
                  ],
                );
              },
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SepetSayfa()),
          );
        },
        backgroundColor: const Color(0xFF3f6205),
        foregroundColor: Colors.white,
        child: const Icon(Icons.shopping_cart),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 6,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.home, color: Color(0xFF3f6205)),
                  Text(
                    "Anasayfa",
                    style: TextStyle(fontSize: 16, color: Color(0xFF3f6205)),
                  ),
                ],
              ),
              const SizedBox(width: 40),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => FavorilerSayfa()),
                  );
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.favorite, color: Color(0xFF3f6205)),
                    Text(
                      "Favoriler",
                      style: TextStyle(fontSize: 16, color: Color(0xFF3f6205)),
                    ),
                  ],
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.person, color: Color(0xFF3f6205)),
                  Text(
                    "Profil",
                    style: TextStyle(fontSize: 16, color: Color(0xFF3f6205)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
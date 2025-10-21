import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yemek_projesi/data/entity/yemekler.dart';
import 'package:yemek_projesi/ui/cubit/favoriler_sayfa_cubit.dart';
import 'package:yemek_projesi/ui/cubit/sepet_sayfa_cubit.dart';

class DetaySayfa extends StatefulWidget {
  final Yemekler yemek;
  final double fiyat;

  const DetaySayfa({super.key, required this.yemek, required this.fiyat});

  @override
  State<DetaySayfa> createState() => _DetaySayfaState();
}

class _DetaySayfaState extends State<DetaySayfa> {
  int adet = 1;

  @override
  Widget build(BuildContext context) {
    final favorilerCubit = context.watch<FavorilerSayfaCubit>();
    bool favoriMi = favorilerCubit.state.any((y) => y.yemek_id == widget.yemek.yemek_id);

    double toplamTutar = widget.fiyat * adet;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 100),
                    child: Image.network(
                      "http://kasimadalan.pe.hu/yemekler/resimler/${widget.yemek.yemek_resim_adi}",
                      height: 200,
                      width: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 16,
                  left: 16,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const CircleAvatar(
                      backgroundColor: Colors.black54,
                      child: Icon(Icons.close, color: Colors.white),
                    ),
                  ),
                ),
                Positioned(
                  top: 24,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Text(
                      "Ürün Detayı",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 16,
                  right: 16,
                  child: GestureDetector(
                    onTap: () {
                      if (favoriMi) {
                        favorilerCubit.favoriCikar(widget.yemek);
                      } else {
                        favorilerCubit.favoriEkle(widget.yemek);
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            favoriMi
                                ? "${widget.yemek.yemek_adi} favorilerden çıkarıldı"
                                : "${widget.yemek.yemek_adi} favorilere eklendi",
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(
                        favoriMi ? Icons.favorite : Icons.favorite_border,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            Text(
              "${widget.yemek.yemek_fiyat} ₺",
              style: const TextStyle(
                  fontSize: 32,
                  color: Color(0xFF3f6205),
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              widget.yemek.yemek_adi,
              style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF444444)),
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    setState(() {
                      if (adet > 1) adet--;
                    });
                  },
                ),
                Text(
                  "$adet",
                  style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF444444)),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    setState(() {
                      adet++;
                    });
                  },
                ),
              ],
            ),

            const Spacer(),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, -2)),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "₺${toplamTutar.toStringAsFixed(0)}",
                    style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3f6205)),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      try {
                        await context.read<SepetSayfaCubit>().yemekEkle(widget.yemek, adet);
                        print("✅ ${adet} adet '${widget.yemek.yemek_adi}' sepete eklendi");
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("$adet adet ${widget.yemek.yemek_adi} sepete eklendi"),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      } catch (e) {
                        print("❌ Sepete ekleme hatası: $e");
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Hata: Sepete eklenemedi."),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3f6205),
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text(
                      "Sepete Ekle",
                      style: TextStyle(fontSize: 28, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

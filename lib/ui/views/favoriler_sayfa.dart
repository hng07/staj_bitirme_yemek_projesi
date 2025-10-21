import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yemek_projesi/data/entity/yemekler.dart';
import 'package:yemek_projesi/ui/cubit/favoriler_sayfa_cubit.dart';

class FavorilerSayfa extends StatelessWidget {
  const FavorilerSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favoriler")),
      body: BlocBuilder<FavorilerSayfaCubit, List<Yemekler>>(
        builder: (context, favoriler) {
          if (favoriler.isEmpty) {
            return const Center(
              child: Text("Favori ürün yok", style: TextStyle(fontSize: 20)),
            );
          }
          return ListView.builder(
            itemCount: favoriler.length,
            itemBuilder: (context, index) {
              final yemek = favoriler[index];
              return ListTile(
                leading: Image.network(
                  "http://kasimadalan.pe.hu/yemekler/resimler/${yemek.yemek_resim_adi}",
                  width: 50,
                ),
                title: Text(yemek.yemek_adi),
                subtitle: Text("${yemek.yemek_fiyat} ₺"),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    context.read<FavorilerSayfaCubit>().favoriCikar(yemek);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

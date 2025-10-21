import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yemek_projesi/data/repo/yemeklerdao_repository.dart';
import 'package:yemek_projesi/ui/cubit/anasayfa_cubit.dart';
import 'package:yemek_projesi/ui/cubit/detay_sayfa_cubit.dart';
import 'package:yemek_projesi/ui/cubit/favoriler_sayfa_cubit.dart';
import 'package:yemek_projesi/ui/cubit/sepet_sayfa_cubit.dart';
import 'package:yemek_projesi/ui/views/anasayfa.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = YemeklerDaoRepository();
    const kullaniciAdi = "hng";

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AnasayfaCubit()),
        BlocProvider(create: (context) => DetaySayfaCubit()),
        BlocProvider(create: (context) => FavorilerSayfaCubit()),
        BlocProvider(create: (context) => SepetSayfaCubit(repo: YemeklerDaoRepository(), kullaniciAdi: "hng",)),
      ],
      child: MaterialApp(
        title: 'Yemek Uygulaması',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const Anasayfa(),
      ),
    );
  }
}




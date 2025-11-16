import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:fake_online_store/viewmodel/wishlist_provider.dart';
import 'package:fake_online_store/viewmodel/auth_bloc/auth_bloc.dart';
import 'package:fake_online_store/viewmodel/item_bloc/item_bloc.dart';
import 'package:fake_online_store/viewmodel/item_bloc/item_event.dart';
import 'package:fake_online_store/repoistory/api_respository.dart';
import 'app_router.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        BlocProvider(create: (context) => AuthBloc(ApiRepository())),
        BlocProvider(
          create: (context) => ItemBloc(ApiRepository())..add(LoadProducts()),
        ),
        ChangeNotifierProvider(
          create: (context) => WishlistProvider()..loadFavorites(),
        ),
        appRouter,
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = Provider.of<GoRouter>(context, listen: false);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
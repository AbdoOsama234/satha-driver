import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'firebase_options.dart';
import 'root.dart';

import 'features/driver/data/driver_repo.dart';
import 'features/driver/logic/driver_cubit.dart';
import 'features/orders/logic/driver_orders_cubit.dart';
import 'features/auth/views/driver_login_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        /// ================= DRIVER =================
        BlocProvider<DriverCubit>(create: (_) => DriverCubit(DriverRepo())),

        /// ================= ORDERS =================
        BlocProvider<DriverOrdersCubit>(
          create: (_) => DriverOrdersCubit()..load(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'سائق السطحة',

        /// ================= LOCALIZATION =================
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar'), Locale('en')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],

        builder: (context, child) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: child!,
          );
        },

        /// ================= THEME =================
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Cairo',
          scaffoldBackgroundColor: Colors.black,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.redAccent,
            brightness: Brightness.dark,
          ),
        ),

        /// ================= ROUTES =================
        initialRoute: '/',
        routes: {
          '/': (_) => const DriverRootView(),
          '/login': (_) => const DriverLoginView(),
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sehati/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:sehati/feature/auth/presentation/ui/login/login_screen.dart';

class Sehati extends StatelessWidget {
  const Sehati({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (context) => AuthCubit(),
        child: LoginScreen(),
      ),
    );
  }
}

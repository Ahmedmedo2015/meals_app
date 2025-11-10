import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meals_app/models/meals_models.dart';
import 'package:meals_app/screens/home_screen.dart';
import 'package:meals_app/screens/meals_screen.dart.dart';
import 'package:meals_app/shared/cubit/cubit/meals_cubit.dart';
import 'package:meals_app/shared/network/dio_helper/dio_helper.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await DioHelper.initializeDio();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MealsCubit()..getAllMeals(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomeScreen(),  
        ),
    );
    
  }
}

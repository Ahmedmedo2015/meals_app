import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meals_app/models/meals_models.dart';
import 'package:meals_app/shared/cubit/cubit/meals_cubit.dart';
import 'package:meals_app/widgets/meals_widgets.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      backgroundColor: Colors.amberAccent[400],
      centerTitle: true,  
        title: Text(
          "Meals App",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          ),
        ),
      body: BlocConsumer<MealsCubit, MealsState>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = MealsCubit.get(context);
          if (state is GetAllMealsLoading) {
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: cubit.allMeals.length,
              itemBuilder: (context, index) {
                final meal = cubit.allMeals[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  child: Column(
                    children: [
                      Image.network(
                        meal.image!,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        // errorBuilder: (context, error, stackTrace) =>
                        //     const Icon(Icons.error),
                      ),
                    ],
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}

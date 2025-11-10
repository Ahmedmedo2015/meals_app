import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meals_app/models/meals_models.dart';
import 'package:meals_app/shared/endpoint/endpoint.dart';
import 'package:meals_app/shared/network/dio_helper/dio_helper.dart';
import 'package:meta/meta.dart';

part 'meals_state.dart';

class MealsCubit extends Cubit<MealsState> {
  MealsCubit() : super(MealsInitial());
  static MealsCubit get(context) => BlocProvider.of(context);
  List<MealsModels> allMeals = [];
  void getAllMeals() async {
    emit(GetAllMealsLoading());
    allMeals.clear();
    
    List<String> endpoints = [
      "api/images/burger",
      "api/images/biryani",
      "api/images/dessert",
      "api/images/pasta",
      "api/images/pizza",
    ];

    try {
      for (var endpoint in endpoints) {
        Response response = await DioHelper.getRequest(endPoint: endpoint);
        if (response.statusCode == 200 && response.data['image'] != null) {
          MealsModels meal = MealsModels(image: response.data['image']);
          allMeals.add(meal);
        }
      }

      emit(GetAllMealsSuccessfuly());
    } catch (error) {
      print("Error fetching meals: $error");
      emit(GetAllMealsWithError());
    }
  }
}

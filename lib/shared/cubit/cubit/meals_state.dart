part of 'meals_cubit.dart';

@immutable
sealed class MealsState {}

final class MealsInitial extends MealsState {}
final class GetAllMealsLoading extends MealsState{}
final class GetAllMealsSuccessfuly extends MealsState{}
final class GetAllMealsWithError extends MealsState{}
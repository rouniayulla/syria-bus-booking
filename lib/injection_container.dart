import 'package:busapp/features/booking/presentation/bloc/bloc/seat_bloc.dart';
import 'package:busapp/features/splash/presentation/bloc/splash_bloc.dart';


import 'package:get_it/get_it.dart';


final sl = GetIt.instance;

Future<void> init() async {
 

  // Bloc
  sl.registerFactory(() => SplashBloc());
  sl.registerFactory(() => SeatLayoutBloc());
 
 
}

import 'package:final_project/features/auth/screens/login_screen.dart';
import 'package:final_project/features/home/screens/home_screen.dart';
import 'package:final_project/features/jobs/cubit/job_bloc/job_cubit.dart' hide SavedJobsCubit;
import 'package:final_project/features/main/screens/main_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/applications/cubit/applications_cubit.dart';
import 'features/jobs/cubit/categories_bloc/categories_cubit.dart';
import 'features/jobs/models/job_model.dart';
import 'features/jobs/services/jobs_service.dart';
import 'features/saved/cubit/saved_jobs_cubit.dart';
import 'features/search/cubit/search_cubit.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
Future<void> main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // try {
  //   final cats = await JobsService.instance.getCategories();
  //   debugPrint('Got ${cats.length} categories, first: ${cats.first.name}');
  // } catch (e) {
  //   debugPrint('API ERROR: $e');
  // }
  // try {
  //   final cats = await JobsService.instance.getCategories();
  //   debugPrint('Got ${cats.length} categories, first: ${cats.first.name}');
  //   final jobs = await JobsService.instance.getJobsByCategory('design');
  //   debugPrint('Got ${jobs.length} design jobs');
  // } catch (e) {
  //   debugPrint('API ERROR: $e');
  // }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ApplicationsCubit()),
          BlocProvider(create: (_) => CategoriesCubit()),
          BlocProvider(create: (_) => JobsCubit()),
          BlocProvider(create: (_) => SearchCubit()),
          BlocProvider(create: (_) => SavedJobsCubit()),


        ],
        child: MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Job Finder',
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasData) return const MainScreen();
        return const LoginScreen();
      },
    ),
        ),
    );
  }
}


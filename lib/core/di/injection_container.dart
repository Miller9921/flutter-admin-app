import 'package:get_it/get_it.dart';
import '../../data/datasources/question_datasource.dart';
import '../../data/datasources/question_local_datasource.dart';
import '../../data/repositories/question_repository_impl.dart';
import '../../domain/repositories/question_repository.dart';
import '../../features/questions/cubit/questions_list_cubit.dart';
import '../../features/questions/cubit/question_editor_cubit.dart';
import '../../features/questions/cubit/question_banks_cubit.dart';

final getIt = GetIt.instance;

void setupDependencyInjection() {
  // DataSources
  getIt.registerLazySingleton<QuestionDataSource>(
    () => QuestionLocalDataSource(),
  );

  // Repositories
  getIt.registerLazySingleton<QuestionRepository>(
    () => QuestionRepositoryImpl(getIt()),
  );

  // Cubits
  getIt.registerFactory<QuestionsListCubit>(
    () => QuestionsListCubit(getIt()),
  );

  getIt.registerFactory<QuestionEditorCubit>(
    () => QuestionEditorCubit(getIt()),
  );

  getIt.registerFactory<QuestionBanksCubit>(
    () => QuestionBanksCubit(getIt()),
  );
}

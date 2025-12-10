import 'package:auto_route/auto_route.dart';
import '../../features/questions/pages/questions_dashboard_page.dart';
import '../../features/questions/pages/question_type_selection_page.dart';
import '../../features/questions/pages/question_editor_page.dart';
import '../../features/questions/pages/create_bank_page.dart';
import '../../features/questions/pages/bulk_upload_results_page.dart';
import '../../domain/entities/question.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends _$AppRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: QuestionsDashboardRoute.page,
          initial: true,
        ),
        AutoRoute(
          page: QuestionTypeSelectionRoute.page,
        ),
        AutoRoute(
          page: QuestionEditorRoute.page,
        ),
        AutoRoute(
          page: CreateBankRoute.page,
        ),
        AutoRoute(
          page: BulkUploadResultsRoute.page,
        ),
      ];
}

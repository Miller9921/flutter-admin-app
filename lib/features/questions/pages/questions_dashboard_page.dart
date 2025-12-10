import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../core/di/injection_container.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_theme.dart';
import '../cubit/questions_list_cubit.dart';
import '../cubit/questions_list_state.dart';
import '../cubit/question_banks_cubit.dart';
import '../cubit/question_banks_state.dart';
import '../widgets/questions_table.dart';
import '../widgets/banks_table.dart';
import '../widgets/bulk_upload_modal.dart';

@RoutePage()
class QuestionsDashboardPage extends StatelessWidget {
  const QuestionsDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<QuestionsListCubit>()..loadQuestions(),
        ),
        BlocProvider(
          create: (_) => getIt<QuestionBanksCubit>()..loadBanks(),
        ),
      ],
      child: const _QuestionsDashboardView(),
    );
  }
}

class _QuestionsDashboardView extends StatefulWidget {
  const _QuestionsDashboardView();

  @override
  State<_QuestionsDashboardView> createState() =>
      _QuestionsDashboardViewState();
}

class _QuestionsDashboardViewState extends State<_QuestionsDashboardView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _showBulkUploadModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => BlocProvider.value(
        value: context.read<QuestionBanksCubit>(),
        child: BulkUploadModal(
          onUpload: (filePath, bankId) {
            context
                .read<QuestionBanksCubit>()
                .bulkUpload(filePath, bankId)
                .then((_) {
              final result =
                  context.read<QuestionBanksCubit>().state.uploadResult;
              if (result != null) {
                context.router.push(BulkUploadResultsRoute(result: result));
              }
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.questionsTitle),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: l10n.questions),
            Tab(text: l10n.banks),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: l10n.search,
                      prefixIcon: const Icon(Icons.search),
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      context.read<QuestionsListCubit>().setSearchQuery(value);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () => _showBulkUploadModal(context),
                  icon: const Icon(Icons.upload),
                  label: Text(l10n.bulkUpload),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.successColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: () {
                    if (_tabController.index == 0) {
                      context.router.push(const QuestionTypeSelectionRoute());
                    } else {
                      context.router.push(const CreateBankRoute());
                    }
                  },
                  icon: const Icon(Icons.add),
                  label: Text(
                    _tabController.index == 0
                        ? l10n.createQuestion
                        : l10n.createBank,
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildQuestionsTab(context),
                _buildBanksTab(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionsTab(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocBuilder<QuestionsListCubit, QuestionsListState>(
      builder: (context, state) {
        if (state.status == QuestionsListStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == QuestionsListStatus.error) {
          return Center(
            child: Text(
              state.errorMessage ?? l10n.error,
              style: const TextStyle(color: AppTheme.dangerColor),
            ),
          );
        }

        return QuestionsTable(
          questions: state.questions,
          onEdit: (id) {
            context.router.push(QuestionEditorRoute(questionId: id));
          },
          onDelete: (id) {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: Text(l10n.delete),
                content: Text(l10n.confirmDelete),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(l10n.cancel),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      context.read<QuestionsListCubit>().deleteQuestion(id);
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.dangerColor,
                    ),
                    child: Text(l10n.delete),
                  ),
                ],
              ),
            );
          },
          onPreview: (id) {
            // Preview functionality
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${l10n.preview}: $id')),
            );
          },
        );
      },
    );
  }

  Widget _buildBanksTab(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocBuilder<QuestionBanksCubit, QuestionBanksState>(
      builder: (context, state) {
        if (state.status == QuestionBanksStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == QuestionBanksStatus.error) {
          return Center(
            child: Text(
              state.errorMessage ?? l10n.error,
              style: const TextStyle(color: AppTheme.dangerColor),
            ),
          );
        }

        return BanksTable(
          banks: state.banks,
          onEdit: (id) {
            context.router.push(CreateBankRoute(bankId: id));
          },
          onDelete: (id) {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: Text(l10n.delete),
                content: Text(l10n.confirmDelete),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(l10n.cancel),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      context.read<QuestionBanksCubit>().deleteBank(id);
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.dangerColor,
                    ),
                    child: Text(l10n.delete),
                  ),
                ],
              ),
            );
          },
          onView: (id) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${l10n.viewDetails}: $id')),
            );
          },
        );
      },
    );
  }
}

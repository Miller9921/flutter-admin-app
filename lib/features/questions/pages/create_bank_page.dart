import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../core/di/injection_container.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/question.dart';
import '../../../domain/entities/question_bank.dart';
import '../cubit/question_banks_cubit.dart';
import '../cubit/question_banks_state.dart';
import '../cubit/questions_list_cubit.dart';
import '../cubit/questions_list_state.dart';
import '../widgets/questions_table.dart';

@RoutePage()
class CreateBankPage extends StatelessWidget {
  final String? bankId;

  const CreateBankPage({
    super.key,
    @PathParam('id') this.bankId,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<QuestionBanksCubit>(),
        ),
        BlocProvider(
          create: (_) => getIt<QuestionsListCubit>()..loadQuestions(),
        ),
      ],
      child: _CreateBankView(bankId: bankId),
    );
  }
}

class _CreateBankView extends StatefulWidget {
  final String? bankId;

  const _CreateBankView({this.bankId});

  @override
  State<_CreateBankView> createState() => _CreateBankViewState();
}

class _CreateBankViewState extends State<_CreateBankView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final List<String> _selectedQuestionIds = [];

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String _getQuestionTypeText(QuestionType type) {
    final l10n = AppLocalizations.of(context)!;
    switch (type) {
      case QuestionType.selection:
        return l10n.questionTypeSelectionChoice;
      case QuestionType.trueFalse:
        return l10n.questionTypeTrueFalse;
      case QuestionType.image:
        return l10n.questionTypeImage;
      case QuestionType.matching:
        return l10n.questionTypeMatching;
      case QuestionType.completion:
        return l10n.questionTypeCompletion;
      case QuestionType.multimedia:
        return l10n.questionTypeMultimedia;
    }
  }

  String _getDifficultyText(Difficulty difficulty) {
    final l10n = AppLocalizations.of(context)!;
    switch (difficulty) {
      case Difficulty.easy:
        return l10n.easy;
      case Difficulty.medium:
        return l10n.medium;
      case Difficulty.hard:
        return l10n.hard;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocListener<QuestionBanksCubit, QuestionBanksState>(
      listener: (context, state) {
        if (state.status == QuestionBanksStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.success)),
          );
          context.router.pop();
        } else if (state.status == QuestionBanksStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage ?? l10n.error),
              backgroundColor: AppTheme.dangerColor,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.bankId != null ? l10n.edit : l10n.createBank,
          ),
          actions: [
            TextButton(
              onPressed: () => context.router.pop(),
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
              ),
              child: Text(l10n.cancel),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () => _saveBank(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.successColor,
              ),
              child: Text(l10n.save),
            ),
            const SizedBox(width: 16),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextFormField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            labelText: l10n.bankName,
                            border: const OutlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return l10n.required;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _descriptionController,
                          decoration: InputDecoration(
                            labelText: l10n.bankDescription,
                            border: const OutlineInputBorder(),
                          ),
                          maxLines: 3,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return l10n.required;
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.questionsInBank,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        BlocBuilder<QuestionsListCubit, QuestionsListState>(
                          builder: (context, state) {
                            if (state.status == QuestionsListStatus.loading) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }

                            if (state.questions.isEmpty) {
                              return Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(32.0),
                                  child: Text(l10n.noData),
                                ),
                              );
                            }

                            return ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: state.questions.length,
                              itemBuilder: (context, index) {
                                final question = state.questions[index];
                                final isSelected =
                                    _selectedQuestionIds.contains(question.id);

                                return CheckboxListTile(
                                  value: isSelected,
                                  onChanged: (value) {
                                    setState(() {
                                      if (value == true) {
                                        _selectedQuestionIds.add(question.id);
                                      } else {
                                        _selectedQuestionIds.remove(question.id);
                                      }
                                    });
                                  },
                                  title: Text(
                                    question.statement.isEmpty
                                        ? '(${l10n.questionStatement})'
                                        : question.statement,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  subtitle: Text(
                                    '${_getQuestionTypeText(question.type)} - ${_getDifficultyText(question.difficulty)}',
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _saveBank(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final bank = QuestionBank(
      id: widget.bankId ?? '',
      name: _nameController.text,
      description: _descriptionController.text,
      questionIds: _selectedQuestionIds,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final cubit = context.read<QuestionBanksCubit>();
    if (widget.bankId != null) {
      cubit.updateBank(bank);
    } else {
      cubit.createBank(bank);
    }
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../core/di/injection_container.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/question.dart';
import '../cubit/question_editor_cubit.dart';
import '../cubit/question_editor_state.dart';
import '../widgets/answer_options_editor.dart';
import '../widgets/matching_pairs_editor.dart';

@RoutePage()
class QuestionEditorPage extends StatelessWidget {
  final String? questionId;
  final QuestionType? type;

  const QuestionEditorPage({
    super.key,
    @PathParam('id') this.questionId,
    @QueryParam('type') this.type,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = getIt<QuestionEditorCubit>();
        if (questionId != null) {
          cubit.loadQuestion(questionId!);
        } else if (type != null) {
          cubit.initializeNewQuestion(type!);
        }
        return cubit;
      },
      child: const _QuestionEditorView(),
    );
  }
}

class _QuestionEditorView extends StatefulWidget {
  const _QuestionEditorView();

  @override
  State<_QuestionEditorView> createState() => _QuestionEditorViewState();
}

class _QuestionEditorViewState extends State<_QuestionEditorView> {
  final _formKey = GlobalKey<FormState>();
  final _statementController = TextEditingController();
  final _tagsController = TextEditingController();
  int _pointValue = 1;
  int? _timeLimit;
  Difficulty _difficulty = Difficulty.medium;

  @override
  void dispose() {
    _statementController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocListener<QuestionEditorCubit, QuestionEditorState>(
      listener: (context, state) {
        if (state.status == QuestionEditorStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.success)),
          );
          context.router.pop();
        } else if (state.status == QuestionEditorStatus.error) {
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
            context.watch<QuestionEditorCubit>().state.isEditMode
                ? l10n.edit
                : l10n.createQuestion,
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
              onPressed: () => _saveQuestion(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.successColor,
              ),
              child: Text(l10n.save),
            ),
            const SizedBox(width: 16),
          ],
        ),
        body: BlocBuilder<QuestionEditorCubit, QuestionEditorState>(
          builder: (context, state) {
            if (state.status == QuestionEditorStatus.loading &&
                state.question == null) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.question == null) {
              return Center(child: Text(l10n.error));
            }

            // Initialize controllers with question data
            if (_statementController.text.isEmpty &&
                state.question!.statement.isNotEmpty) {
              _statementController.text = state.question!.statement;
              _tagsController.text = state.question!.tags.join(', ');
              _pointValue = state.question!.pointValue;
              _timeLimit = state.question!.timeLimit;
              _difficulty = state.question!.difficulty;
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBasicInfo(context, state.question!),
                    const SizedBox(height: 24),
                    _buildQuestionContent(context, state.question!),
                    const SizedBox(height: 24),
                    _buildConfiguration(context, state.question!),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBasicInfo(BuildContext context, Question question) {
    final l10n = AppLocalizations.of(context)!;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: _statementController,
              decoration: InputDecoration(
                labelText: l10n.questionStatement,
                border: const OutlineInputBorder(),
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Required';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<Difficulty>(
                    value: _difficulty,
                    decoration: InputDecoration(
                      labelText: l10n.difficulty,
                      border: const OutlineInputBorder(),
                    ),
                    items: [
                      DropdownMenuItem(
                        value: Difficulty.easy,
                        child: Text(l10n.easy),
                      ),
                      DropdownMenuItem(
                        value: Difficulty.medium,
                        child: Text(l10n.medium),
                      ),
                      DropdownMenuItem(
                        value: Difficulty.hard,
                        child: Text(l10n.hard),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _difficulty = value;
                        });
                      }
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _tagsController,
                    decoration: InputDecoration(
                      labelText: l10n.tags,
                      hintText: 'tag1, tag2, tag3',
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionContent(BuildContext context, Question question) {
    final l10n = AppLocalizations.of(context)!;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.answerOptions,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildTypeSpecificEditor(context, question),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeSpecificEditor(BuildContext context, Question question) {
    final l10n = AppLocalizations.of(context)!;

    switch (question.type) {
      case QuestionType.matching:
        return MatchingPairsEditor(
          pairs: question.matchingPairs,
          onPairsChanged: (pairs) {
            context.read<QuestionEditorCubit>().updateQuestion(
                  question.copyWith(matchingPairs: pairs),
                );
          },
        );

      case QuestionType.completion:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.completionFormat),
            const SizedBox(height: 8),
            const Text(
              'Ejemplo: "La capital de España es @@Madrid@@"',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        );

      case QuestionType.image:
        return Column(
          children: [
            OutlinedButton.icon(
              onPressed: () {
                // Image upload functionality
              },
              icon: const Icon(Icons.upload),
              label: Text(l10n.uploadImage),
            ),
            const SizedBox(height: 16),
            AnswerOptionsEditor(
              options: question.options,
              allowMultiple: question.allowMultipleAnswers,
              onOptionsChanged: (options) {
                context.read<QuestionEditorCubit>().updateQuestion(
                      question.copyWith(options: options),
                    );
              },
              onAllowMultipleChanged: (value) {
                context.read<QuestionEditorCubit>().updateQuestion(
                      question.copyWith(allowMultipleAnswers: value),
                    );
              },
            ),
          ],
        );

      case QuestionType.multimedia:
        return Column(
          children: [
            OutlinedButton.icon(
              onPressed: () {
                // File upload functionality
              },
              icon: const Icon(Icons.upload),
              label: Text(l10n.uploadFile),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: l10n.embedUrl,
                hintText: 'https://...',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            AnswerOptionsEditor(
              options: question.options,
              allowMultiple: question.allowMultipleAnswers,
              onOptionsChanged: (options) {
                context.read<QuestionEditorCubit>().updateQuestion(
                      question.copyWith(options: options),
                    );
              },
              onAllowMultipleChanged: (value) {
                context.read<QuestionEditorCubit>().updateQuestion(
                      question.copyWith(allowMultipleAnswers: value),
                    );
              },
            ),
          ],
        );

      default:
        return AnswerOptionsEditor(
          options: question.options,
          allowMultiple: question.allowMultipleAnswers,
          onOptionsChanged: (options) {
            context.read<QuestionEditorCubit>().updateQuestion(
                  question.copyWith(options: options),
                );
          },
          onAllowMultipleChanged: (value) {
            context.read<QuestionEditorCubit>().updateQuestion(
                  question.copyWith(allowMultipleAnswers: value),
                );
          },
        );
    }
  }

  Widget _buildConfiguration(BuildContext context, Question question) {
    final l10n = AppLocalizations.of(context)!;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: TextFormField(
                initialValue: _pointValue.toString(),
                decoration: InputDecoration(
                  labelText: l10n.pointValue,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {
                    _pointValue = int.tryParse(value) ?? 1;
                  });
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextFormField(
                initialValue: _timeLimit?.toString() ?? '',
                decoration: InputDecoration(
                  labelText: l10n.timeLimit,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {
                    _timeLimit = int.tryParse(value);
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveQuestion(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final cubit = context.read<QuestionEditorCubit>();
    final question = cubit.state.question!;

    final tags = _tagsController.text
        .split(',')
        .map((tag) => tag.trim())
        .where((tag) => tag.isNotEmpty)
        .toList();

    final updatedQuestion = question.copyWith(
      statement: _statementController.text,
      difficulty: _difficulty,
      tags: tags,
      pointValue: _pointValue,
      timeLimit: _timeLimit,
    );

    cubit.updateQuestion(updatedQuestion);
    cubit.saveQuestion();
  }
}

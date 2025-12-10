// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter/material.dart' as _i1;
import '../../domain/entities/question.dart' show QuestionType;
import '../../domain/entities/bulk_upload_result.dart' show BulkUploadResult;

/// generated route for
/// [QuestionsDashboardPage]
class QuestionsDashboardRoute extends PageRouteInfo<void> {
  const QuestionsDashboardRoute({List<PageRouteInfo>? children})
      : super(
          QuestionsDashboardRoute.name,
          initialChildren: children,
        );

  static const String name = 'QuestionsDashboardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const QuestionsDashboardPage();
    },
  );
}

/// generated route for
/// [QuestionTypeSelectionPage]
class QuestionTypeSelectionRoute extends PageRouteInfo<void> {
  const QuestionTypeSelectionRoute({List<PageRouteInfo>? children})
      : super(
          QuestionTypeSelectionRoute.name,
          initialChildren: children,
        );

  static const String name = 'QuestionTypeSelectionRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const QuestionTypeSelectionPage();
    },
  );
}

/// generated route for
/// [QuestionEditorPage]
class QuestionEditorRoute extends PageRouteInfo<QuestionEditorRouteArgs> {
  QuestionEditorRoute({
    _i1.Key? key,
    String? questionId,
    QuestionType? type,
    List<PageRouteInfo>? children,
  }) : super(
          QuestionEditorRoute.name,
          args: QuestionEditorRouteArgs(
            key: key,
            questionId: questionId,
            type: type,
          ),
          initialChildren: children,
        );

  static const String name = 'QuestionEditorRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<QuestionEditorRouteArgs>(
        orElse: () => const QuestionEditorRouteArgs(),
      );
      return QuestionEditorPage(
        key: args.key,
        questionId: args.questionId,
        type: args.type,
      );
    },
  );
}

class QuestionEditorRouteArgs {
  const QuestionEditorRouteArgs({
    this.key,
    this.questionId,
    this.type,
  });

  final _i1.Key? key;
  final String? questionId;
  final QuestionType? type;

  @override
  String toString() {
    return 'QuestionEditorRouteArgs{key: $key, questionId: $questionId, type: $type}';
  }
}

/// generated route for
/// [CreateBankPage]
class CreateBankRoute extends PageRouteInfo<CreateBankRouteArgs> {
  CreateBankRoute({
    _i1.Key? key,
    String? bankId,
    List<PageRouteInfo>? children,
  }) : super(
          CreateBankRoute.name,
          args: CreateBankRouteArgs(
            key: key,
            bankId: bankId,
          ),
          initialChildren: children,
        );

  static const String name = 'CreateBankRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreateBankRouteArgs>(
        orElse: () => const CreateBankRouteArgs(),
      );
      return CreateBankPage(
        key: args.key,
        bankId: args.bankId,
      );
    },
  );
}

class CreateBankRouteArgs {
  const CreateBankRouteArgs({
    this.key,
    this.bankId,
  });

  final _i1.Key? key;
  final String? bankId;

  @override
  String toString() {
    return 'CreateBankRouteArgs{key: $key, bankId: $bankId}';
  }
}

/// generated route for
/// [BulkUploadResultsPage]
class BulkUploadResultsRoute
    extends PageRouteInfo<BulkUploadResultsRouteArgs> {
  BulkUploadResultsRoute({
    _i1.Key? key,
    required BulkUploadResult result,
    List<PageRouteInfo>? children,
  }) : super(
          BulkUploadResultsRoute.name,
          args: BulkUploadResultsRouteArgs(
            key: key,
            result: result,
          ),
          initialChildren: children,
        );

  static const String name = 'BulkUploadResultsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BulkUploadResultsRouteArgs>();
      return BulkUploadResultsPage(
        key: args.key,
        result: args.result,
      );
    },
  );
}

class BulkUploadResultsRouteArgs {
  const BulkUploadResultsRouteArgs({
    this.key,
    required this.result,
  });

  final _i1.Key? key;
  final BulkUploadResult result;

  @override
  String toString() {
    return 'BulkUploadResultsRouteArgs{key: $key, result: $result}';
  }
}

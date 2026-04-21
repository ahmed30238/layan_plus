import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/core/helper_methods/helper_methods.dart';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:layan_plus/core/network/end_points.dart';
import 'package:layan_plus/core/network/network_call.dart';
import 'package:layan_plus/features/children/repo/create_child_repo.dart';
import 'package:layan_plus/features/children/repo/delete_child_repo.dart';
import 'package:layan_plus/features/children/model/create_child_model.dart';
import 'package:layan_plus/features/children/model/get_children_list_model.dart';

abstract class ChildrenState {}

class ChildrenInitial extends ChildrenState {}

class ChildrenLoading extends ChildrenState {}

class ChildrenLoaded extends ChildrenState {
  final List<ChildData> children;
  ChildrenLoaded(this.children);
}

class ChildrenError extends ChildrenState {
  final String message;
  ChildrenError(this.message);
}

class ChildAdding extends ChildrenState {}

class ChildAdded extends ChildrenState {}

class ChildAddingError extends ChildrenState {
  final String message;
  ChildAddingError(this.message);
}

class ChildDeleting extends ChildrenState {}

class ChildDeleted extends ChildrenState {}

class ChildDeletingError extends ChildrenState {
  final String message;
  ChildDeletingError(this.message);
}

class ChildData {
  final int? id;
  final String name;
  final String? age;
  final String? avatar;
  final int? level;
  final int? points;
  final int? targetPoints;
  final String? rewardName;
  final String? rewardIcon;
  final bool? isDefaultChild;

  ChildData({
    this.id,
    required this.name,
    this.age,
    this.avatar,
    this.level,
    this.points,
    this.targetPoints,
    this.rewardName,
    this.rewardIcon,
    this.isDefaultChild,
  });

  double get progress {
    if (points != null && targetPoints != null && targetPoints! > 0) {
      return (points! / targetPoints!).clamp(0.0, 1.0);
    }
    return 0.0;
  }
}

class ChildrenCubit extends Cubit<ChildrenState> {
  List<ChildData> _children = [];
  List<ChildData> get children => _children;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  ChildrenCubit() : super(ChildrenInitial());

  Future<void> getChildren() async {
    emit(ChildrenLoading());
    try {
      final response = await _fetchChildrenFromApi();
      _children = response;
      emit(ChildrenLoaded(_children));
    } catch (e) {
      _errorMessage = e.toString();
      emit(ChildrenError(_errorMessage ?? 'Failed to load children'));
    }
  }

  Future<List<ChildData>> _fetchChildrenFromApi() async {
    try {
      final response = await NetworkCall().get(path: EndPoints.getChildrenList);

      if (response?.data == null) {
        throw Exception('Invalid response');
      }

      final data = response!.data as Map<String, dynamic>;
      final childrenModel = GetChildrenListModel.fromJson(data);

      if (childrenModel.results == null) {
        return [];
      }

      return childrenModel.results!.map((child) {
        return ChildData(
          id: child.id,
          name: child.name ?? child.displayName ?? '',
          age: child.age?.toString(),
          avatar: child.avatar?.toString(),
          level: child.level,
          points: child.points,
          targetPoints: child.prizePointsGoal,
          rewardName: child.prize?.toString(),
          isDefaultChild: child.isDefaultChild,
        );
      }).toList();
    } on DioException catch (e) {
      log('DioException in getChildren: ${e.message}');
      rethrow;
    } catch (e) {
      log('Error in getChildren: $e');
      rethrow;
    }
  }

  Future<void> addChild({required String name, String? age}) async {
    emit(ChildAdding());
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final newChild = ChildData(
        id: _children.length + 1,
        name: name,
        age: age,
        level: 1,
        points: 0,
        targetPoints: 1000,
        rewardName: 'هدية جديدة',
        rewardIcon: 'card_giftcard',
      );
      _children.add(newChild);
      emit(ChildAdded());
      emit(ChildrenLoaded(_children));
    } on DioException catch (e) {
      _errorMessage = parseDioError(e);
      emit(ChildAddingError(_errorMessage ?? 'Failed to add child'));
    } catch (e, stack) {
      log('Unexpected error during addChild', error: e, stackTrace: stack);
      emit(ChildAddingError('حدث خطأ غير متوقع'));
    }
  }

  Future<void> deleteChild(String childId) async {
    emit(ChildDeleting());
    try {
      await DeleteChildRepo.deleteChild(childId);
      _children.removeWhere((child) => child.id == int.tryParse(childId));
      emit(ChildDeleted());
      emit(ChildrenLoaded(_children));
    } catch (e) {
      final errorMessage = e.toString();
      log('Error during deleteChild: $errorMessage');
      emit(ChildDeletingError(errorMessage));
    }
  }

  Future<void> createChild(Map<String, dynamic> body) async {
    emit(ChildAdding());
    try {
      final CreateChildModel createdChild = await CreateChildRepo.createChild(
        body,
      );
      final newChild = ChildData(
        id: createdChild.animalCode != null ? _children.length + 1 : null,
        name: createdChild.displayName ?? createdChild.name ?? '',
        age: createdChild.birthDate,
        avatar: createdChild.avatar?.toString(),
        level: 1,
        points: 0,
        targetPoints: 1000,
      );
      _children.add(newChild);
      emit(ChildAdded());
      emit(ChildrenLoaded(_children));
    } on DioException catch (e) {
      _errorMessage = parseDioError(e);
      emit(ChildAddingError(_errorMessage ?? 'Failed to add child'));
    } catch (e, stack) {
      log('Unexpected error during createChild', error: e, stackTrace: stack);
      emit(ChildAddingError('حدث خطأ غير متوقع'));
    }
  }

  void refresh() {
    emit(ChildrenLoaded(_children));
  }
}

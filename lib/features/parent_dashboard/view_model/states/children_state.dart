import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/core/helper_methods/helper_methods.dart';
import 'dart:developer';
import 'package:dio/dio.dart';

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

  ChildrenCubit() : super(ChildrenInitial()) {
    _loadMockChildren();
  }
  
  void _loadMockChildren() {
    _children = [
      ChildData(
        id: 1,
        name: 'زيد',
        age: '8 سنوات',
        avatar: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAm7N_gDkJ3sy1npohoLrdkvIxR37iFXv5r68WUKOL3-wKwlzY0fZIPPI2pCF0eR_ocsLZVWmZQJ8Vlaw8ENJ0XmLwmOEbZMnYOPWarsSuGj3wNFXCjN3X_sFstnkhTdvIQnw_3IQ5zNLzfqpwSwJ53_G9M7uaKmPmvudcg5sswKJXF0rvm8Lhn-CbPNram0wYck60vZ0xu86W9mfZqc9gCM-sb1oKGTw6AkUJLsqPYW_L-bVjsWkU0mSHogghysCJ5bHrO1-WNuSA',
        level: 5,
        points: 3200,
        targetPoints: 5000,
        rewardName: 'دراجة هوائية',
        rewardIcon: 'pedal_bike',
      ),
      ChildData(
        id: 2,
        name: 'ليلى',
        age: '6 سنوات',
        avatar: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCnnswtGDR8OnJIIH17RUwTDhIdPo3bazNuoCS_TZ9qw-AaYVxAhd5DBpL-IaEf6ADwaW5ojuj6nR66UcA8XwhMAxgzMaHm90WCKWUpzRW03b2yslQWfeCo3zPSf2uUYHe-FEQKNUu9bb4HDhxg45BVZD_ut3yl6i-WC1VUiMavJPDodizRuPqx5cdWnStdSxMo4mdGrbuVjMtINabLBqS-KefORVsV7x3u4lFOlzmJLt2Vpwc3EIQ23IX7PCLR2n2z1QA6YiNtwkc',
        level: 3,
        points: 1250,
        targetPoints: 2000,
        rewardName: 'مجموعة تلوين',
        rewardIcon: 'palette',
      ),
    ];
    emit(ChildrenLoaded(_children));
  }

  Future<void> addChild({
    required String name,
    String? age,
  }) async {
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

  Future<void> deleteChild(int childId) async {
    emit(ChildDeleting());
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      _children.removeWhere((child) => child.id == childId);
      emit(ChildDeleted());
      emit(ChildrenLoaded(_children));
    } on DioException catch (e) {
      _errorMessage = parseDioError(e);
      emit(ChildDeletingError(_errorMessage ?? 'Failed to delete child'));
    } catch (e, stack) {
      log('Unexpected error during deleteChild', error: e, stackTrace: stack);
      emit(ChildDeletingError('حدث خطأ غير متوقع'));
    }
  }
  
  void refresh() {
    emit(ChildrenLoaded(_children));
  }
}
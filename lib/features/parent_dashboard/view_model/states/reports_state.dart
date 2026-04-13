import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/core/helper_methods/helper_methods.dart';
import 'dart:developer';
import 'package:dio/dio.dart';

abstract class ReportsState {}

class ReportsInitial extends ReportsState {}

class ReportsLoading extends ReportsState {}

class ReportsLoaded extends ReportsState {
  final List<ReportData> reports;
  ReportsLoaded(this.reports);
}

class ReportsError extends ReportsState {
  final String message;
  ReportsError(this.message);
}

class ReportData {
  final String id;
  final String title;
  final String date;
  final String? childName;
  final String type;
  
  ReportData({
    required this.id,
    required this.title,
    required this.date,
    this.childName,
    required this.type,
  });
}

class ReportsCubit extends Cubit<ReportsState> {
  List<ReportData> _reports = [];
  List<ReportData> get reports => _reports;
  
  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  ReportsCubit() : super(ReportsInitial()) {
    _loadMockReports();
  }
  
  void _loadMockReports() {
    _reports = [
      ReportData(
        id: '1',
        title: 'تقرير قراءة شهر مارس',
        date: '2024-03-31',
        type: 'reading',
      ),
      ReportData(
        id: '2',
        title: 'تقدم زيد في القصص',
        date: '2024-03-28',
        childName: 'زيد',
        type: 'progress',
      ),
    ];
    emit(ReportsLoaded(_reports));
  }

  Future<void> loadReports() async {
    emit(ReportsLoading());
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      emit(ReportsLoaded(_reports));
    } on DioException catch (e) {
      _errorMessage = parseDioError(e);
      emit(ReportsError(_errorMessage ?? 'Failed to load reports'));
    } catch (e, stack) {
      log('Unexpected error during loadReports', error: e, stackTrace: stack);
      emit(ReportsError('حدث خطأ غير متوقع'));
    }
  }
  
  void refresh() {
    emit(ReportsLoaded(_reports));
  }
}
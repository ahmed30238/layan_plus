import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/features/children/model/create_child_model.dart';
import 'package:layan_plus/features/children/model/get_children_available_animals_model.dart';
import 'package:layan_plus/features/children/repo/create_child_repo.dart';
import 'package:layan_plus/features/children/repo/get_children_available_animals_repo.dart';

enum ChildrenStatus { initial, loading, loaded, error }

class ChildrenState {
  final ChildrenStatus status;
  final List<GetChildrenAvailableAnimalsModel>? availableAnimals;
  final CreateChildModel? createdChild;
  final String? errorMessage;

  const ChildrenState({
    this.status = ChildrenStatus.initial,
    this.availableAnimals,
    this.createdChild,
    this.errorMessage,
  });

  ChildrenState copyWith({
    ChildrenStatus? status,
    List<GetChildrenAvailableAnimalsModel>? availableAnimals,
    CreateChildModel? createdChild,
    String? errorMessage,
  }) {
    return ChildrenState(
      status: status ?? this.status,
      availableAnimals: availableAnimals ?? this.availableAnimals,
      createdChild: createdChild ?? this.createdChild,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class ChildrenCubit extends Cubit<ChildrenState> {
  ChildrenCubit() : super(const ChildrenState());

  Future<void> fetchAvailableAnimals() async {
    emit(state.copyWith(status: ChildrenStatus.loading));

    try {
      final animals =
          await GetChildrenAvailableAnimalsRepo.getAvailableAnimals();
      emit(
        state.copyWith(
          status: ChildrenStatus.loaded,
          availableAnimals: animals,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ChildrenStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> createChild(Map<String, dynamic> body) async {
    emit(state.copyWith(status: ChildrenStatus.loading));

    try {
      final child = await CreateChildRepo.createChild(body);
      emit(state.copyWith(status: ChildrenStatus.loaded, createdChild: child));
    } catch (e) {
      emit(
        state.copyWith(
          status: ChildrenStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}

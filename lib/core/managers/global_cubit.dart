import 'package:flutter_bloc/flutter_bloc.dart';

class GlobalState {
  final int selectedNavIndex;
  final String searchQuery;
  final bool isSearchFocused;

  GlobalState({
    this.selectedNavIndex = 0,
    this.searchQuery = '',
    this.isSearchFocused = false,
  });

  GlobalState copyWith({
    int? selectedNavIndex,
    String? searchQuery,
    bool? isSearchFocused,
  }) {
    return GlobalState(
      selectedNavIndex: selectedNavIndex ?? this.selectedNavIndex,
      searchQuery: searchQuery ?? this.searchQuery,
      isSearchFocused: isSearchFocused ?? this.isSearchFocused,
    );
  }
}

class GlobalCubit extends Cubit<GlobalState> {
  GlobalCubit() : super(GlobalState());

  void selectNavItem(int index) {
    emit(state.copyWith(selectedNavIndex: index));
  }

  void updateSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  void setSearchFocused(bool focused) {
    emit(state.copyWith(isSearchFocused: focused));
  }

  void clearSearch() {
    emit(state.copyWith(searchQuery: '', isSearchFocused: false));
  }
}

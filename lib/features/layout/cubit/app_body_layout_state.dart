part of 'app_body_layout_cubit.dart';

class AppBodyLayoutState {
  final int selectedNavIndex;

  const AppBodyLayoutState({
    this.selectedNavIndex = 0,
  });

  AppBodyLayoutState copyWith({
    int? selectedNavIndex,
  }) {
    return AppBodyLayoutState(
      selectedNavIndex: selectedNavIndex ?? this.selectedNavIndex,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppBodyLayoutState &&
          runtimeType == other.runtimeType &&
          selectedNavIndex == other.selectedNavIndex;

  @override
  int get hashCode => selectedNavIndex.hashCode;
}

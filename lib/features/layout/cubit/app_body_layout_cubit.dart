import 'package:flutter_bloc/flutter_bloc.dart';
part 'app_body_layout_state.dart';

class AppBodyLayoutCubit extends Cubit<AppBodyLayoutState> {
  AppBodyLayoutCubit() : super(const AppBodyLayoutState());

  void changeBodySection(int navIndex) {
    emit(state.copyWith(selectedNavIndex: navIndex));
  }

  void resetToHome() {
    emit(state.copyWith(selectedNavIndex: 0));
  }
}

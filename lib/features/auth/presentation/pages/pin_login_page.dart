import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:easy_localization/easy_localization.dart';
import 'package:pos_system/features/auth/presentation/widgets/login_content_section.dart';
import 'package:pos_system/generated/assets.dart';
// import '../../../../core/theme/app_colors.dart';
import '../cubit/pin_login_cubit.dart';

class PinLoginPage extends StatelessWidget {
  const PinLoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (context) => PinLoginCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child:
               Row(
            children: [
              Expanded(
                flex: 1,
                child:Image.asset(Assets.imagesBackgroundContainer,
                  fit: BoxFit.fill,
                  height: double.infinity,
                ),
              ),
              Expanded(
                flex: 1,
                child: LoginContentSection(),
              ),
            ],
          )

        ),
      ),
    );
  }
}

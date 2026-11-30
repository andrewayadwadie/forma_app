import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/theme/app_colors.dart';
import '../../../enums/verification_fields.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';

import '../../../../../../../core/enums/request_state.dart';
import '../../../bloc/login_bloc.dart';

class OtpFieldsBuilder extends StatefulWidget {
  const OtpFieldsBuilder({super.key});

  @override
  State<OtpFieldsBuilder> createState() => _OtpFieldsBuilderState();
}

class _OtpFieldsBuilderState extends State<OtpFieldsBuilder> {
  final TextEditingController pinController = TextEditingController();
  final FocusNode focusNode = FocusNode();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    pinController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  void initState() {
    focusNode.requestFocus();
    context.read<LoginBloc>().add(LoginEvent.started());
    super.initState();
  }

  final PinTheme defaultPinTheme = PinTheme(
    width: 50.w,
    height: 50.h,
    textStyle:
        GoogleFonts.inter(fontSize: 16.w, color: AppColors.black, height: 2.4),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: AppColors.grey),
    ),
  );
  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state.requestState == RequestState.error) {
          pinController.clear();
          context.read<LoginBloc>().add(LoginEvent.resetState());
        }
      },
      child: Form(
        key: formKey,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Pinput(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            controller: pinController,
            focusNode: focusNode,
            length: 6,
            defaultPinTheme: defaultPinTheme,
            separatorBuilder: (index) => SizedBox(width: 5.w),
            validator: (value) {
              return null;
            },
            hapticFeedbackType: HapticFeedbackType.mediumImpact,
            onCompleted: (pin) {},
            onChanged: (value) {
              context.read<LoginBloc>().add(LoginEvent.updateFields(
                  VerificationFields.verificationCode, value));
            },
            cursor: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  margin: const EdgeInsets.only(bottom: 9),
                  width: 22,
                  height: 1,
                  color: AppColors.primaryColor,
                ),
              ],
            ),
            focusedPinTheme: defaultPinTheme.copyWith(
              decoration: defaultPinTheme.decoration!.copyWith(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.primaryColor),
              ),
            ),
            submittedPinTheme: defaultPinTheme.copyWith(
              decoration: defaultPinTheme.decoration!.copyWith(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.primaryColor),
              ),
            ),
            errorPinTheme: defaultPinTheme.copyBorderWith(
              border: Border.all(color: Colors.redAccent),
            ),
          ),
        ),
      ),
    );
  }
}

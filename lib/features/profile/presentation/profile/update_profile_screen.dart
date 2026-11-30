import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/app_text_form_field.dart';
import '../../../../core/shared_widgets/app_toast.dart';
import '../../../../core/shared_widgets/sheets/base_app_sheet.dart';
import '../../../auth/presentation/shared/phone_entry.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../core/enums/request_state.dart';
import 'bloc/profile_bloc.dart';
import 'enums/profile_fields.dart';
import 'widgets/profile_image_builder.dart';

@RoutePage()
class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final FocusNode _fullNameNode = FocusNode();
  final FocusNode _emailNode = FocusNode();
  final FocusNode _phoneNode = FocusNode();
  final FocusNode _birthDateNode = FocusNode();

  @override
  void dispose() {
    _fullNameNode.dispose();
    _emailNode.dispose();
    _phoneNode.dispose();
    _birthDateNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state.requestState == RequestState.error) {
          AppToast.showErrorToast(context, state.errorMsg ?? "");
          context.read<ProfileBloc>().add(ProfileEvent.resetUpdateState());
        }
      },
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          return PopScope(
            onPopInvokedWithResult: (didPop, result) {
              context.read<ProfileBloc>().add(ProfileEvent.resetUpdateState());
            },
            child: Scaffold(
              appBar: PreferredSize(
                  preferredSize: Size.fromHeight(150.h),
                  child: ProfileImageBuilder(update: true)),
              body: Container(
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    AppTextFormField(
                      labelText: LocaleKeys.full_name,
                      hintText: LocaleKeys.full_name,
                      initValue: state.user?.name,
                      node: _fullNameNode,
                      onChanged: (value) => context.read<ProfileBloc>().add(
                          ProfileEvent.updateField(
                              ProfileFields.fullName, value)),
                      onFieldSubmitted: (value) {
                        _phoneNode.requestFocus();
                      },
                    ),
                    Gap(16.h),
                    PhoneEntry(
                      margin: EdgeInsets.zero,
                      initValue: state.user?.phone,
                      node: _phoneNode,
                      onChanged: (value) => context.read<ProfileBloc>().add(
                          ProfileEvent.updateField(ProfileFields.phone, value)),
                      onFieldSubmitted: (value) {
                        _emailNode.requestFocus();
                      },
                    ),
                    Gap(16.h),
                    AppTextFormField(
                      hintText: LocaleKeys.email,
                      initValue: state.user?.email,
                      labelText: LocaleKeys.email,
                      keyboard: TextInputType.emailAddress,
                      onChanged: (value) => context.read<ProfileBloc>().add(
                          ProfileEvent.updateField(ProfileFields.email, value)),
                      node: _emailNode,
                      onFieldSubmitted: (value) {
                        _birthDateNode.requestFocus();
                      },
                    ),
                    Gap(16.h),
                    AppTextFormField(
                      labelText: LocaleKeys.birth_date,
                      hintText: LocaleKeys.birth_date,
                      onChanged: (value) => context.read<ProfileBloc>().add(
                          ProfileEvent.updateField(
                              ProfileFields.birthDate, value)),
                      initValue:
                          state.user?.birthDate ?? tr(LocaleKeys.not_set),
                      node: _birthDateNode,
                      readOnly: true,
                      onTap: () {
                        showBaseAppSheet(
                          AppSheetModel(
                            height: MediaQuery.sizeOf(context).height * 0.9,
                            context: context,
                            title: LocaleKeys.select_date,
                            child: SizedBox(
                              height: MediaQuery.sizeOf(context).height * 0.7,
                              child: DatePickerDialog(
                                  helpText: '',
                                  firstDate: DateTime(2000),
                                  lastDate: DateTime.now()),
                            ),
                          ),
                        );
                      },
                      onFieldSubmitted: (value) {
                        FocusScope.of(context).unfocus();
                      },
                    ),
                  ],
                ),
              ),
              bottomNavigationBar: AppButton.bottomOfScreen(
                enable: enableUpdate(state),
                loading: state.requestState == RequestState.loading,
                onTap: () => context
                    .read<ProfileBloc>()
                    .add(ProfileEvent.updateUserProfile()),
                title: LocaleKeys.continuee,
              ),
            ),
          );
        },
      ),
    );
  }

  bool enableUpdate(ProfileState state) {
    bool enable = false;
    if (state.updtedImage != null ||
        state.user?.name != state.updatedFullName ||
        state.user?.phone != state.updatedPhone ||
        state.user?.email != state.updatedEmail ||
        state.user?.birthDate != state.updatedBirthDate) {
      enable = true;
    }
    return enable;
  }
}

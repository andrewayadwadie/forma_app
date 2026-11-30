import 'package:auto_route/auto_route.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/shared_widgets/loading_widget.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../core/theme/app_colors.dart';
import 'bloc/forma_programs_bloc.dart';
import '../../shared/widgets/form_slider_item_card.dart';
import 'package:gap/gap.dart';

import '../../../../core/enums/request_state.dart';
import '../../../../core/router/router.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../generated/translations.g.dart';
import '../../data/models/program-model/program_model.dart';
import '../../shared/widgets/forma_app_bar.dart';

@RoutePage()
class FormaProgramsScreen extends StatelessWidget {
  const FormaProgramsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt.get<FormaProgramsBloc>()..add(FormaProgramsEvent.started()),
      child: Scaffold(
        appBar: FormaAppBar(),
        body: Column(
          children: [
            BlocBuilder<FormaProgramsBloc, FormaProgramsState>(
              builder: (context, state) {
                if (state.requestState == RequestState.loading) {
                  return Container(
                      height: MediaQuery.sizeOf(context).height * 0.7,
                      alignment: Alignment.center,
                      child: LoadingWidget());
                }
                List<ProgramModel> programs = state.programs;
                return CarouselSlider(
                  items: List.generate(programs.length, (index) {
                    return FormSliderItemCard(
                      programModel: programs[index],
                    );
                  }),
                  options: CarouselOptions(
                    height: MediaQuery.sizeOf(context).height * 0.7,
                    aspectRatio: 2 / 4,
                    viewportFraction: 0.9,
                    initialPage: 0,
                    enableInfiniteScroll: false,
                    reverse: false,
                    autoPlay: true,
                    autoPlayInterval: const Duration(seconds: 3),
                    autoPlayAnimationDuration:
                        const Duration(milliseconds: 800),
                    autoPlayCurve: Curves.fastOutSlowIn,
                    enlargeCenterPage: true,
                    enlargeFactor: 0.2,
                    onPageChanged: (page, _) {},
                    scrollDirection: Axis.horizontal,
                  ),
                );
              },
            ),
            Gap(10.h),
            AppButton.basic(
              onTap: () {
                context.router.push(FormaQuizRoute());
              },
              title: LocaleKeys.help_me_decide,
              appButtonConfig: AppButtonConfig(
                  width: 330.w,
                  borderRadius: 28.r,
                  backgroundColor: AppColors.white,
                  textStyle: AppTextStyle.posteramaBalckW400F18,
                  border: BorderSide(
                    color: AppColors.black,
                  )),
            ),
          ],
        ),
      ),
    );
  }
}

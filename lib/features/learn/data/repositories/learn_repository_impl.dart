import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../models/module_model.dart';
import '../../domain/usecase/get_modules_list_usecase.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repositories/base_learn_repository.dart';

@Injectable(as: BaseLearnRepository)
class LearnRepositoryImpl implements BaseLearnRepository {
  @override
  Future<Either<Failure, List<ModuleModel>>> getModulesList(
      GetModulesListParams params) async {
    // TODO: implement getModulesList
    return Right(modules);
  }
  // Implement abstract methods here
}

List<ModuleModel> modules = List.generate(4, (index) {
  return ModuleModel(
    id: index + 1,
    title: "Module ${index + 1}",
    videosList: videos,
    storiesList: [
      ModuleStoryModel(
        id: index + 1,
        text: "lorem ip..",
        imagesUrl: [
          "https://s3-alpha-sig.figma.com/img/1e4c/47d2/d3ca70fb7dbfdc2db2f292d14f7b22b9?Expires=1735516800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=NJ5sng4kmZD43uBG8wQTnWN5qDjdUfJFT7LGwSyYd-gPA3ISLlm-LTJpfXeIEx9Iqrha6Gs68bOIXdxc3dtCYgGXlLaMzKiNYQtbzayXOEzTfkN8c9RDXsqkH-05DD9gEmEOLN3-EAOCUu-avnEz8g1xsvzS2t7YvtrpqZt6R1edkC-RmOhiqfm0mekcx6o3B6YwvERI-jEyuKmFlG0YKLrwc7BtLf1B6lp2CjMIQkv-N9qStcMtNjKCeah9Egn4~-uq8ATzgvwelaHuf6pm~7a-KolxTXRq~~evhVbsNo1Fv7PUGUQMKmfJOJ3RLterepQN0S9vANTBJJis1mBg~A__",
        ],
        thumbal:
            "https://s3-alpha-sig.figma.com/img/1e4c/47d2/d3ca70fb7dbfdc2db2f292d14f7b22b9?Expires=1735516800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=NJ5sng4kmZD43uBG8wQTnWN5qDjdUfJFT7LGwSyYd-gPA3ISLlm-LTJpfXeIEx9Iqrha6Gs68bOIXdxc3dtCYgGXlLaMzKiNYQtbzayXOEzTfkN8c9RDXsqkH-05DD9gEmEOLN3-EAOCUu-avnEz8g1xsvzS2t7YvtrpqZt6R1edkC-RmOhiqfm0mekcx6o3B6YwvERI-jEyuKmFlG0YKLrwc7BtLf1B6lp2CjMIQkv-N9qStcMtNjKCeah9Egn4~-uq8ATzgvwelaHuf6pm~7a-KolxTXRq~~evhVbsNo1Fv7PUGUQMKmfJOJ3RLterepQN0S9vANTBJJis1mBg~A__",
      ),
    ],
  );
});

List<ModuleVideoModel> videos = [
  ModuleVideoModel(
    id: 1,
    title: "Video Name: Lorem Ipsum is simply dummy.",
    videoDuration: "6:32",
    avatarUrl:
        "https://s3-alpha-sig.figma.com/img/5abf/3e4c/ab4664c88a71d28c02a02a834cbedb6e?Expires=1735516800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=CA5OVk~ow59ANcvPa9Jkq8qLLtnTsIR7eX4bpKT~QNcxWok0n40Lgx208Uja2JFcsiZzsKM3DD280peb3yN0J2tvc42s7qjIchE82em6QgymYYdaPROGyE~uj6xHKFPxYrhCdu6nXNwFRKJnI1w4X5E80djLDMFj-s71jir2nInJ8rxcR5vgPrxReW3dFxZ2miEeJ1UswuptHpJU47X1UUOqbkiQd9La3N9nJ0QZadIU5ntSs9QR2Ogs1OZVQI9JaHC7zbnwXBPBQAMvqgQu2nyiuONGsfKiml20ox3aAMkvnAiA4MaqxCssLzwUwqHFjKzOgxPdeXVdOUkCAbrolA__",
    image:
        "https://s3-alpha-sig.figma.com/img/55bd/7efe/2cc9198f1e9991a1e90f71d0535d646a?Expires=1735516800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=Gco1R69iNKazlnr3daUw9Z8H-xdptFhUzBoydA-Jt0P1I-ectqcc6CGwashiuezZWFHCpcl3uDcY6xQ8FWat7dpllDrtC~kvrKxLs1Qy9hTtTRRPx7jJKtym6whsSGC1D8at3ZDZtsc3Zsw8oYFW0hpWevAMjexHonMYMSPTm1djnh~ep8ftEtFb-9Jvg8NM7rrxrH8OXUpBaOzhWMtRbxGCx4s7NDQHn5hooXMXG8EsP-QR0q808G9CNTnTi8ifM7mWmETg1Oci5UpSELmlsXVsg9EoX7FKtGJg4kEyXuu2OKi8u4V626XxEUsGiNglUNcT0J6jL5iS98ZFeiPkPw__",
  ),
  ModuleVideoModel(
      id: 2,
      title: "Video Name: Lorem Ipsum is simply dummy.",
      videoDuration: "6:32",
      avatarUrl:
          "https://s3-alpha-sig.figma.com/img/1c4f/cef4/3e47277a7d9f76dbb773671df13c1b05?Expires=1735516800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=Wr2sfMncajC9Yc-8HxO-Ik4kKvm7IC~WUX4J-QqF9VCfWx7JAg5SZI2ErYx28WNi6Ol2XCr9xbWHYf9ukZ2oyFaI8aHGI9A9dHNMEvUJSkH4nhuN9tMO145bEQIM8sA33~oED7hmFVI2T6hPLL9JRKPyq-PmxJaSCGCyqIEw3~N2T-a69RgJQ5-9Dq4llsPR4GBH5qW-N2KDm88~rtVTEZFl5RPyuWP8K~Q8qxk9JjcTuc6tOfdMDCZ-HTLtvMmzR0mtZZuHcK8cM9CmSkOcPJoM3u5tYj77DFBiioggT0KMRxwSCKsPEG7VnoJOemVmIyqNwJUAprDXjQB7UNpD7Q__",
      image:
          "https://s3-alpha-sig.figma.com/img/13de/e57d/8c3cad89a276ae058448ef91da0e7933?Expires=1735516800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=TS21NVY1hYdGp4XPqICH4MXnl8jM5keNdejrhI2zdIDXKRxzl8xpbdYS7JKanN7lscwcrom8SQdlI1pOCZI-Ews7ElR7PImbsnfLEX375tLrr10D3gnBUH24Cjr~YmBcZI6I1NrTAr2Jlmw0MAJWOr31JcoPewZRtbvqLF8cByInrVkCO0LQCGwmVnuY5DpEFFaPZPswGWl~bxoWLJ9pscG0RZHteVVJRKHqbqdX5vX97ZkGCy3kmufPZeoo598GGogcO95n-mV0hXJlhg8vIJstd-feDPscdzRu0Di0yzlS-kWwjoabBC92vizr2Jm0pY9VhqU-xsel6I-x~bjXbQ__"),
];

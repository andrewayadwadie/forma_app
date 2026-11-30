import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';

import '../../constants/app_images.dart';

class RoundedCachedImage extends StatelessWidget {
  final RoundedCachedImageModel model;
  const RoundedCachedImage({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final decorationCurve = BoxDecoration(
      color: model.outerBorderColor,
      shape: model.isCircle != null && model.isCircle!
          ? BoxShape.circle
          : BoxShape.rectangle,
      borderRadius: model.isCircle != null && model.isCircle!
          ? null
          : BorderRadius.circular(model.curve),
    );
    switch (model.imageType) {
      case ImageTypes.assets:
        return _buildAssetImage();
      case ImageTypes.files:
        return _buildFileImage();
      case ImageTypes.svg:
        return _buildSvgImage();
      case ImageTypes.network:
        return _buildNetworkImage(decorationCurve);
    }
  }

  _buildFileImage() {
    return Container(
      width: model.width,
      height: model.height,
      decoration: BoxDecoration(
        shape: model.isCircle != null && model.isCircle!
            ? BoxShape.circle
            : BoxShape.rectangle,
        borderRadius: model.isCircle != null && model.isCircle!
            ? null
            : BorderRadius.circular(model.curve),
        image: model.file == null
            ? null
            : DecorationImage(
                image: FileImage(model.file!),
                fit: model.boxFit ?? BoxFit.cover),
      ),
    );
  }

  _buildSvgImage() {
    return Container(
      width: model.width,
      height: model.height,
      decoration: BoxDecoration(
        shape: model.isCircle != null && model.isCircle!
            ? BoxShape.circle
            : BoxShape.rectangle,
        borderRadius: model.isCircle != null && model.isCircle!
            ? null
            : BorderRadius.circular(model.curve),
      ),
      child: SvgPicture.asset(model.url!),
    );
  }

  CachedNetworkImage _buildNetworkImage(BoxDecoration decorationCurve) {
    return CachedNetworkImage(
      imageUrl: model.url ?? '',
      width: model.width,
      height: model.height,
      fit: model.boxFit,
      imageBuilder: (context, imageProvider) => Container(
        width: model.width,
        height: model.height,
        decoration: BoxDecoration(
          shape: model.isCircle != null && model.isCircle!
              ? BoxShape.circle
              : BoxShape.rectangle,
          borderRadius: model.isCircle != null && model.isCircle!
              ? null
              : BorderRadius.circular(model.curve),
          image: DecorationImage(
              image: imageProvider, fit: model.boxFit ?? BoxFit.cover),
        ),
      ),
      placeholder: (context, url) =>
          model.placeHolderWidget ?? Container(decoration: decorationCurve),
      errorWidget: (context, url, error) => Container(
        width: model.width,
        height: model.height,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(10),
        child: model.errorWidget ?? Image.asset(AppImages.logo),
      ),
    );
  }

  Container _buildAssetImage() {
    return Container(
      width: model.width,
      height: model.height,
      decoration: BoxDecoration(
        shape: model.isCircle != null && model.isCircle!
            ? BoxShape.circle
            : BoxShape.rectangle,
        borderRadius: model.isCircle != null && model.isCircle!
            ? null
            : BorderRadius.circular(model.curve),
        image: DecorationImage(
            image: AssetImage(model.url!), fit: model.boxFit ?? BoxFit.cover),
      ),
    );
  }
}

class RoundedCachedImageModel {
  final String? url;
  final File? file;
  final double curve;
  final bool showBorder;
  final Widget? placeHolderWidget;
  final Widget? errorWidget;
  final BoxFit? boxFit;
  final Color? outerBorderColor;
  final Color? innerBorderColor;
  final double? width, height;
  final bool? isCircle;
  final ImageTypes imageType;

  RoundedCachedImageModel({
    Key? key,
    this.url,
    this.file,
    this.showBorder = false,
    this.curve = 10,
    this.placeHolderWidget,
    this.errorWidget,
    this.boxFit,
    this.width,
    this.height,
    this.isCircle,
    this.outerBorderColor,
    this.innerBorderColor,
    this.imageType = ImageTypes.network,
  });
}

class AppImageConfig {
  final File? file;
  final String? image;
  final double? width, height, raduis;
  final bool? isCircle;
  final ImageTypes imageType;
  AppImageConfig(
      {this.image,
      this.height,
      this.width,
      this.raduis,
      this.isCircle,
      this.file,
      this.imageType = ImageTypes.network});
}

enum ImageTypes {
  network,
  assets,
  files,
  svg,
}

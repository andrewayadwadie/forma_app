import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';

class RoundedCachedImage extends StatelessWidget {
  final RoundedCachedImageModel model;

  const RoundedCachedImage({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: model.onTap,
      child: _buildWidget(),
    );
  }

  _buildWidget() {
    switch (model.imageType) {
      case ImageTypes.assets:
        return _buildAssetImage();
      case ImageTypes.files:
        return _buildFileImage();
      case ImageTypes.svg:
        return _buildSvgImage();
      case ImageTypes.network:
        return _buildNetworkImage();
    }
  }

  _buildFileImage() {
    return Container(
      width: model.width,
      height: model.height,
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.black,
        ),
        shape: model.isCircle != null && model.isCircle!
            ? BoxShape.circle
            : BoxShape.rectangle,
        borderRadius: model.isCircle != null && model.isCircle!
            ? null
            : BorderRadius.circular(model.curve),
        image: model.file == null
            ? null
            : DecorationImage(image: FileImage(model.file!), fit: BoxFit.cover),
      ),
    );
  }

  _buildSvgImage() {
    return Container(
      width: model.width,
      height: model.height,
      decoration: BoxDecoration(
        border: _buildBorder(),
        shape: model.isCircle != null && model.isCircle!
            ? BoxShape.circle
            : BoxShape.rectangle,
        borderRadius: _buildRadius(),
      ),
      child: SvgPicture.asset(model.url!),
    );
  }

  CachedNetworkImage _buildNetworkImage() {
    return CachedNetworkImage(
      imageUrl: model.url ?? 'https://via.placeholder.com/150',
      width: model.width,
      height: model.height,
      fit: model.boxFit,
      imageBuilder: (context, imageProvider) => Container(
        width: model.width,
        height: model.height,
        decoration: BoxDecoration(
          border: _buildBorder(),
          shape: model.isCircle == true ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: _buildRadius(),
          image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
        ),
      ),
      placeholder: (context, url) =>
          model.placeHolderWidget ??
          Container(
              width: model.width,
              height: model.height,
              decoration: _buildDecoration(),
              child: const Center(
                  child: CircularProgressIndicator(
                      color: AppColors.primaryColor))),
      errorWidget: (context, url, error) => Container(
        width: model.width,
        height: model.height,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(0),
        child: model.errorWidget ?? Image.network('https://placehold.co/400'),
      ),
    );
  }

  Container _buildAssetImage() {
    return Container(
      width: model.width,
      height: model.height,
      decoration: BoxDecoration(
        border: _buildBorder(),
        shape: model.isCircle != null && model.isCircle!
            ? BoxShape.circle
            : BoxShape.rectangle,
        borderRadius: _buildRadius(),
        image:
            DecorationImage(image: AssetImage(model.url!), fit: BoxFit.cover),
      ),
    );
  }

  BoxDecoration _buildDecoration() {
    return BoxDecoration(
      color: model.outerBorderColor,
      shape: model.isCircle != null && model.isCircle!
          ? BoxShape.circle
          : BoxShape.rectangle,
      borderRadius: _buildRadius(),
    );
  }

  _buildRadius() {
    return model.isCircle != null && model.isCircle!
        ? null
        : model.borderRadius ?? BorderRadius.circular(model.curve);
  }

  _buildBorder() {
    return model.withBorder
        ? Border.all(
            color: AppColors.primaryColor,
            width: 4,
          )
        : null;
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
  final BorderRadiusGeometry? borderRadius;
  final bool withBorder;
  final VoidCallback? onTap;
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
    this.borderRadius,
    this.withBorder = false,
    this.onTap,
  });
}

enum ImageTypes {
  network,
  assets,
  files,
  svg,
}

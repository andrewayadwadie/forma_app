import 'dart:io';

import 'package:camera/camera.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../bloc/add_photo_progress_bloc.dart';
import '../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../../core/theme/app_colors.dart';

class CustomCameraWidget extends StatefulWidget {
  const CustomCameraWidget({super.key});

  @override
  State<CustomCameraWidget> createState() => _CustomCameraWidgetState();
}

class _CustomCameraWidgetState extends State<CustomCameraWidget> {
  late List<CameraDescription> cameras;
  late CameraController _cameraController;
  bool _isFlashOn = false;
  int _selectedCameraIndex = 0;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    // Fetch available cameras
    cameras = await availableCameras();

    // Initialize the first camera
    _cameraController = CameraController(
      cameras[_selectedCameraIndex],
      ResolutionPreset.high,
    );

    await _cameraController.initialize();

    setState(() {
      _isInitialized = true;
    });
  }

  void _toggleFlash() async {
    if (_cameraController.value.flashMode == FlashMode.off) {
      await _cameraController.setFlashMode(FlashMode.torch);
    } else {
      await _cameraController.setFlashMode(FlashMode.off);
    }
    setState(() {
      _isFlashOn = !_isFlashOn;
    });
  }

  void _switchCamera() async {
    _selectedCameraIndex =
        (_selectedCameraIndex + 1) % cameras.length; // Toggle camera
    _cameraController = CameraController(
      cameras[_selectedCameraIndex],
      ResolutionPreset.high,
    );
    await _cameraController.initialize();
    setState(() {});
  }

  @override
  void dispose() {
    _cameraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 20.h),
      child: Column(
        children: [
          SizedBox(
            height: 350.h,
            width: 280.w,
            child: Stack(
              fit: StackFit.expand,
              children: [
                _isInitialized && _cameraController.value.isInitialized
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(16.r),
                        child: CameraPreview(_cameraController),
                      )
                    : const Center(child: CircularProgressIndicator()),

                // Overlay for buttons
                PositionedDirectional(
                    end: 10.w,
                    top: 10.h,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: AppColors.black.withValues(alpha: 0.1),
                      ),
                      padding: EdgeInsets.all(10.w),
                      child: IconWidget(
                        iconConfig: IconConfig(
                          name: AppIcons.flashIcon,
                          width: 24.w,
                          height: 24.w,
                          onTap: () => _toggleFlash(),
                        ),
                      ),
                    )),
              ],
            ),
          ),
          Gap(20.h),
          SizedBox(
            width: 280.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconWidget(
                  iconConfig: IconConfig(
                      name: AppIcons.cameraswitchIcon,
                      onTap: () {
                        _switchCamera();
                      }),
                ),
                AppButton.icon(
                  onTap: () async {
                    if (_cameraController.value.isTakingPicture) return;
                    XFile image = await _cameraController.takePicture();
                    if (!context.mounted) return;
                    context.read<AddPhotoProgressBloc>().add(
                        AddPhotoProgressEvent.selectImage(File(image.path)));
                  },
                  appButtonConfig: AppButtonConfig(
                    borderRadius: 60.r,
                    width: 207.w,
                    height: 50.h,
                  ),
                  title: LocaleKeys.take_photo,
                  iconConfig: IconConfig(
                    name: AppIcons.cameraIcon,
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
/*
     // Capture Button (placeholder)
                GestureDetector(
                  onTap: () async {
                    if (_cameraController.value.isTakingPicture) return;
                    XFile picture = await _cameraController.takePicture();
                    // Handle the captured image
                    print("Picture saved at: ${picture.path}");
                  },
                  child: CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.camera, color: Colors.black, size: 30),
                  ),
                ),

                // Camera Switch Button
                IconButton(
                  icon: Icon(
                    Icons.switch_camera,
                    color: Colors.white,
                    size: 30,
                  ),
                  onPressed: _switchCamera,
                ),
            */

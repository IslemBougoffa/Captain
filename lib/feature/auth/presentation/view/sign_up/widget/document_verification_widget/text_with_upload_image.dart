import 'package:dotted_border/dotted_border.dart';
import 'package:image_picker/image_picker.dart';
import 'package:Captain/core/constants/app_imports.dart';

class TextWithUploadImage extends StatelessWidget {
  final String title;
  final String imagePath;
  final bool isLargeScreen;
  final ValueChanged<String> onImageSelected;

  const TextWithUploadImage({super.key, required this.title, required this.imagePath, required this.onImageSelected, required this.isLargeScreen});

  Future<String?> getImageOnTap() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    return pickedFile?.path;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: isLargeScreen ? 24.sp : 20.sp, color: AppTheme.whiteColor),
        ),
        GestureDetector(
          onTap: () async {
            final path = await getImageOnTap();
            if (path != null && path.isNotEmpty) {
              onImageSelected(path);
            }
          },
          child: DottedBorder(
            options: RoundedRectDottedBorderOptions(
              radius: Radius.circular(10.r),
              color: AppTheme.whiteColor,
              dashPattern: [5, 5],
              padding: EdgeInsets.zero,
            ),
            child: Container(
              alignment: Alignment.center,
              height: 150.h,
              decoration: BoxDecoration(color: AppTheme.greyLightColor, borderRadius: BorderRadius.circular(10)),
              child: imagePath.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(10),
                      child: Image.file(File(imagePath), fit: BoxFit.fill, width: double.infinity, height: 150.h),
                    )
                  : Text(AppString.upload, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppTheme.whiteColor)),
            ),
          ),
        ),
      ],
    );
  }
}

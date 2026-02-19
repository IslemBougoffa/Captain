import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/feature/auth/presentation/view/sign_up/widget/document_verification_widget/text_with_upload_image.dart';

class DocumentVerificationScreen extends StatefulWidget {
  final bool isFromProfile;

  const DocumentVerificationScreen({super.key, required this.isFromProfile});

  @override
  State<DocumentVerificationScreen> createState() => _DocumentVerificationScreenState();
}

class _DocumentVerificationScreenState extends State<DocumentVerificationScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AuthenticationProvider>(context, listen: true);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: CustomAppBar(title: widget.isFromProfile ? AppString.documentVerification : ''),
      body: ResponsiveBuilder(
        builder: (context, sizingInformation) {
          final isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;

          final horizontalPadding = isLargeScreen ? MediaQuery.of(context).size.width * 0.15 : 20.w;
          final maxWidth = sizingInformation.isDesktop ? 900.w : 600.w;

          return Align(
            alignment: isLargeScreen ? AlignmentGeometry.center : AlignmentGeometry.topLeft,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.only(left: horizontalPadding, right: horizontalPadding),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if(!widget.isFromProfile) ...[
                            Text(
                              AppString.documentVerification,
                              style: textTheme.displayMedium?.copyWith(
                                fontSize: isLargeScreen ? 42.sp : 28.sp,
                                color: AppTheme.whiteColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Gap(sizingInformation.isDesktop ? 20.h : 10.h),
                            Text(
                              AppString.documentVerificationDesc,
                              style: textTheme.titleLarge?.copyWith(
                                fontSize: isLargeScreen ? 28.sp : 18.sp,
                                color: AppTheme.greyLightHoverColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Gap(20.h),
                          ],
                          TextWithUploadImage(
                            isLargeScreen: isLargeScreen,
                            title: AppString.birthCertificate,
                            imagePath: provider.birthCerImage,
                            onImageSelected: (path) {
                              provider.setBirthCertificate(path);
                            },
                          ),
                          Gap(20.h),
                          TextWithUploadImage(
                            isLargeScreen: isLargeScreen,
                            title: AppString.certificateOfRegistration,
                            imagePath: provider.certificationRegImage,
                            onImageSelected: (path) {
                              provider.setCertificateOfRegistration(path);
                            },
                          ),
                          Gap(20.h),
                          TextWithUploadImage(
                            isLargeScreen: isLargeScreen,
                            title: AppString.drivingLicense,
                            imagePath: provider.drivingLicImage,
                            onImageSelected: (path) {
                              provider.setDrivingLicense(path);
                            },
                          ),
                          Gap(20.h),
                          TextWithUploadImage(
                            isLargeScreen: isLargeScreen,
                            title: AppString.nationalIDProof,
                            imagePath: provider.idProofImage,
                            onImageSelected: (path) {
                              provider.setIdProof(path);
                            },
                          ),
                          Gap(20.h),
                          TextWithUploadImage(
                            isLargeScreen: isLargeScreen,
                            title: AppString.panCard,
                            imagePath: provider.panCardImage,
                            onImageSelected: (path) {
                              provider.setPanCard(path);
                            },
                          ),
                          Gap(30.h),
                        ],
                      ),
                    ),
                  ),
                  Center(
                    child: CustomButton(
                      margin: EdgeInsets.only(left: horizontalPadding, right: horizontalPadding,top: 10),
                      width: isLargeScreen ? MediaQuery.of(context).size.width / 1.5 : MediaQuery.of(context).size.width,
                      textStyle: textTheme.headlineMedium!.copyWith(fontSize: isLargeScreen ? 28.sp : 16.sp, color: AppTheme.textPrimaryColor),
                      onPressed: widget.isFromProfile
                          ? () {
                              context.pop();
                            }
                          : () {
                              // if (provider.birthCerImage.isEmpty ||
                              //     provider.certificationRegImage.isEmpty ||
                              //     provider.drivingLicImage.isEmpty ||
                              //     provider.idProofImage.isEmpty ||
                              //     provider.panCardImage.isEmpty) {
                              //   CommonSnackBar.failSnackBar(message: "Please Select Add Images", context: context);
                              // } else {
                              //   context.pushNamed(Routes.vehicleRegistrationScreen.name, queryParameters: {AppConstants.isFromProfile: 'false'});
                              // }
                        
                                context.pushNamed(Routes.vehicleRegistrationScreen.name, queryParameters: {AppConstants.isFromProfile: 'false'});
                            },
                      text: widget.isFromProfile ? AppString.update : AppString.next,
                    ),
                  ),
                  // Gap(20.h),
                  Gap(MediaQuery.of(context).viewPadding.bottom + 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

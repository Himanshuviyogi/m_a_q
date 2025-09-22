import 'dart:convert';

import 'package:dio/dio.dart';


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart' hide Response, FormData, MultipartFile;
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:m_a_q/dialogues/new_email_dialogue.dart';
import 'package:m_a_q/dialogues/new_email_otp.dart';
import 'package:m_a_q/modals/product_info_model.dart';
import 'package:m_a_q/modals/profile_info_model.dart';
import 'package:m_a_q/modals/withdraw_history.dart';
import 'package:m_a_q/utils/common.dart';
import 'package:path_provider/path_provider.dart';

import '../api/rest_client.dart';
import '../screen/activation_screen.dart';
import '../screen/commission_history.dart';
import '../screen/product_information.dart';
import '../screen/referral_page.dart';
import '../screen/team_screen.dart';
import '../screen/withdraw_history_page.dart';
import '../utils/common_colors.dart';
import '../utils/utility.dart';
class ProfileController extends GetxController{
  RxBool isLoading = true.obs;
  ProfileInfoModel profileInfo = ProfileInfoModel();
  RxBool isError = false.obs;

  RestClient restClient = RestClient();
  RxStatus status = RxStatus.loading();
  var data;



  TextEditingController firstNameController   = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController facebookController = TextEditingController();
  TextEditingController youtubeController = TextEditingController();
  TextEditingController twitterController = TextEditingController();
  TextEditingController instagramController = TextEditingController();
  TextEditingController linkedinController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  TextEditingController dialogNewEmail = TextEditingController();
  TextEditingController otpController = TextEditingController();

  RxString imageUrl = "".obs;
  RxInt value = 0.obs;
  RxString countryCode = "+91".obs;
  @override
  void onInit() {

    isLoading.value = true;

    getprofileData();
    // if(data!=null && Utility.isUpdate==false){
    //   isLoading.value = false;
    // }
    // else{
    //   Utility.isUpdate = false;
    // }






    super.onInit();
  }


  getImageGallery() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      imageUrl.value = image.path;
      final compressedImagePath = await _compressImage(image.path);
      if (compressedImagePath != null) {
        // Use the compressed image file path here
        imageUrl.value = compressedImagePath;
        //Get.back();
        uploadUserProfile(imageUrl.value);
      }
    }
    update();


  }



  Future<String?> _compressImage(String filePath) async {
    final tempDir = await getTemporaryDirectory();
    final tempPath = tempDir.path;
    final fileName = DateTime
        .now()
        .millisecondsSinceEpoch
        .toString() + '.jpg';
    final compressedFilePath = '$tempPath/$fileName';

    final result = await FlutterImageCompress.compressAndGetFile(
      filePath,
      compressedFilePath,
      quality: 85,
      minWidth: 1024,
      minHeight: 1024,
      format: CompressFormat.jpeg,
    );

    if (result != null && result.lengthSync() <= 2 * 1024 * 1024) {
      return result.path;
    } else {
      // Handle the case where compression was not successful or the compressed image exceeds 2 MB
      return null;
    }
  }

  uploadUserProfile(String path) async {
    isLoading.value = true;
    try {
      var formData = FormData.fromMap({
        'file':
        await MultipartFile.fromFile(path, filename: path
            .split('/')
            .last),
        //'type': 5

      });

      //api/User/uploadProfileImage
      //api/User/uploadProfileImage

      var response = await restClient.postImage(
          path: 'api/User/uploadProfileImage',
          data: formData);

      // print(response.)

      // print(response);


      if (response.statusCode == 200) {
        Utility.showSnackBar("Message", response.data["message"]);
        imageUrl.value = response.data["data"]["getResult"];

        isLoading.value = false;
       //editProfileData();

        // print('');
      }
    } catch (e) {
      isLoading.value = false;
      //Utility.showSnackBar("signup field", "${e}");
      print(e);
    }
  }


  //
  //
  // getImageGallery(int id) async {
  //   final ImagePicker picker = ImagePicker();
  //   final XFile? image = await picker.pickImage(source: ImageSource.gallery);
  //   // if (image != null) {
  //   //   userImage.value = image.path;
  //   //   Get.back();
  //   //   uploadUserProfile(userImage.value);
  //   // }
  //   if(id == 0){
  //     if (image != null) {
  //       imageUrl.value = image.path;
  //       final compressedImagePath = await _compressImage(image.path);
  //       if (compressedImagePath != null) {
  //         // Use the compressed image file path here
  //         imageUrl.value = compressedImagePath;
  //         print(imageUrl.value);
  //         Get.back();
  //         uploadUserProfile(imageUrl.value);
  //       }
  //     }
  //     update();
  //   }else{
  //     if (image != null) {
  //       adharUrl.value = image.path;
  //       final compressedImagePath = await _compressImage(image.path);
  //       if (compressedImagePath != null) {
  //         // Use the compressed image file path here
  //         adharUrl.value = compressedImagePath;
  //         print(adharUrl.value);
  //         Get.back();
  //         adharImageUploadApi(adharUrl.value);
  //       }
  //     }
  //     update();
  //   }
  //
  // }
  //
  // getImageCamera(int id) async {
  //   final ImagePicker picker = ImagePicker();
  //   final XFile? image = await picker.pickImage(source: ImageSource.camera);
  //   if(id ==0){
  //     if (image != null) {
  //       imageUrl.value = image.path;
  //       final compressedImagePath = await _compressImage(image.path);
  //       if (compressedImagePath != null) {
  //         // Use the compressed image file path here
  //         imageUrl.value = compressedImagePath;
  //         print(imageUrl.value);
  //         Get.back();
  //         uploadUserProfile(imageUrl.value);
  //       }
  //     }
  //     update();
  //   }else{
  //     if (image != null) {
  //       adharUrl.value = image.path;
  //       final compressedImagePath = await _compressImage(image.path);
  //       if (compressedImagePath != null) {
  //         // Use the compressed image file path here
  //         adharUrl.value = compressedImagePath;
  //         print(adharUrl.value);
  //         Get.back();
  //         adharImageUploadApi(adharUrl.value);
  //       }
  //     }
  //     update();
  //   }
  //
  // }


  void openEditProfilee(){

    firstNameController.text = profileInfo.name ?? "";
    lastNameController.text = profileInfo.lastName ?? "";
    userNameController.text = profileInfo.userName ?? "";
    mobileController.text = profileInfo.phoneNo ?? "";
    emailController.text = profileInfo.email ?? "";
    facebookController.text = profileInfo.facebook ?? "";
    youtubeController.text = profileInfo.youtube ?? "";
    twitterController.text = profileInfo.twitter ?? "";
    instagramController.text = profileInfo.instagram ?? "";
    linkedinController.text = profileInfo.linkedin ?? "";
    websiteController.text = profileInfo.website ?? "";
  }

  void editprofileData() async {


    if(imageUrl.isEmpty){
      // Utility.showSnackBar("Upload image", "Profile image is required");
      // return;

      imageUrl.value = "http://43.231.127.206/maq/assets/images/logo.png";
    }



      Utility.showProgress(Get.context!,"Logging in");
      try {
        Map<String, dynamic> mData = {
          "tokenId":Common.bearerToken,
          "name":firstNameController.text  ,
          "lastName": lastNameController.text,
          "phoneNo":  mobileController.text,
          "email":  emailController.text,
          "userName": userNameController.text,
          "fileUrl": imageUrl.value,
          "instagram": instagramController.text,
          "youtube": youtubeController.text ,
          "facebook": facebookController.text,
          "twitter": twitterController.text ,
          "linkedin": linkedinController.text,
          "webSite": websiteController.text,
          "countryCode" : countryCode.value,
          "rank": profileInfo.rank
        };

        print("Data :  ${jsonEncode(mData)}");
        var response = await restClient.post(path: 'api/User/updateProfile', data: mData);


        if (response.statusCode == 200) {
          Utility.hideProgress(Get.context!);

          Map<String, dynamic> mData = response.data;
          data = mData['data']['updateProfile'];
          profileInfo = ProfileInfoModel.fromJson(data);
          countryCode.value = profileInfo.countryCode?? "+91";
          value.value +=1;
          Get.back();
          Utility.showSnackBar("Updated", "Profile Update Successful");
        }
        else{
          Utility.hideProgress(Get.context!);
        }
      } catch (error) {
        print(error);
        //isLoggingIn.value = false;
        Utility.hideProgress(Get.context!);
        if(Utility.CurrentStatusCode == 401){

          Utility.showSnackBar("Update failed !", error.toString());
          return;
        }

        Utility.showSnackBar("Login error", error.toString());
      }

  }

  void editEmail(){
    dialogNewEmail.clear();
    Get.dialog(Dialog(

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0.0,
      insetPadding: EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: Colors.transparent,
      child:  NewEmailDialogue(),
    ),
        barrierColor: Colors.black.withOpacity(.9)
    );
  }
  void sendEmailForOtpVerification(BuildContext context) async{
    Utility.showProgress(Get.context!, "Sending Otp");

    try {
      Map<String, dynamic> mData = {
        "newEmail": dialogNewEmail.text.toString()
      };
      var response = await restClient.post(
          path: 'api/User/sendOtpForEmailVerification', data: mData);


      Utility.hideProgress(Get.context);
      if (response.statusCode == 200) {
        Get.back();
        showNewEmailOtpDialogue();
      }
    } catch (error) {
      Utility.hideProgress(Get.context);

      Utility.showSnackBar("Login error", error.toString());
    }
  }

  void showNewEmailOtpDialogue(){
    otpController.clear();

    Get.dialog(Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0.0,
      insetPadding: EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: Colors.transparent,
      child: NewEmailOtpDialogue(),
    ),
        barrierColor: Colors.black.withOpacity(.9)
    );
  }





  void refreshProfileData() async {
    try {


      var response = await restClient.get(path: 'api/User/getProfile');
      print(response.data);

      if (response.statusCode == 200) {


        Map<String, dynamic> mData = response.data;
        data = mData['data']['getResult'];
        profileInfo = ProfileInfoModel.fromJson(data);
        imageUrl.value = profileInfo.fileUrl ?? "http://43.231.127.206/maq/assets/images/logo.png";

        // profileInfo =  json.decode(data);
        isLoading.value=false;
        isError.value = false;
        Get.back();

      }

    } catch (error) {
      print(error.toString());
      isError.value = true;
      isLoading.value=false;
      if(Utility.CurrentStatusCode == 401){

        Utility.showSnackBar("Invalid Credentials.", "Internal Error");
        return;
      }

      Utility.showSnackBar("Login error", error.toString());
    }
  }
  void getprofileData() async {
    isLoading.value=true;
    try {


      var response = await restClient.get(path: 'api/User/getProfile');
      print(response.data);

      if (response.statusCode == 200) {


        Map<String, dynamic> mData = response.data;
        data = mData['data']['getResult'];
        profileInfo = ProfileInfoModel.fromJson(data);
        imageUrl.value = profileInfo.fileUrl ?? "http://43.231.127.206/maq/assets/images/logo.png";


        // profileInfo =  json.decode(data);
        isLoading.value=false;
        isError.value = false;

      }

    } catch (error) {
      print(error.toString());
      isError.value = true;
      isLoading.value=false;
      if(Utility.CurrentStatusCode == 401){

        Utility.showSnackBar("Invalid Credentials.", "Internal Error");
        return;
      }

      Utility.showSnackBar("Login error", error.toString());
    }
  }
  void switchPage( int index){
    switch (index){
      case 0:
        Get.to(WithdrawHistoryPage(),transition: Transition.noTransition);
        break;
      case 1:
        Get.to(DashboardScreen(),transition: Transition.noTransition);
        break;
      case 2:
        Get.to(CommissionHistory(),transition: Transition.noTransition);
        break;
      case 3:
        Get.to(ReferralPage(),transition: Transition.noTransition);
        break;
      case 4:
        Get.to(ProductInformationScreen(),transition: Transition.noTransition);
        break;

      case 5:
        Get.to(ActivationPage(),transition: Transition.noTransition);
        break;
    }}

  void VerifyOtp() async{
    Utility.showProgress(Get.context!,"Logging in");
    try {

      Map<String, dynamic> mData = {
        "email": profileInfo.email,
        "otp": otpController.text
      };

      var response = await restClient.post(path: 'api/User/emailVerificationByOtp', data: mData);


      Utility.hideProgress(Get.context!);
      print(Utility.CurrentStatusCode.toString());

      if (response.statusCode == 200) {
        Map<String, dynamic> mData = response.data;



      UpdateEmail();

      }





    } catch (error) {

      Utility.hideProgress(Get.context!);


      Utility.showSnackBar("Unsuccessful !", error.toString());
    }
  }


  void UpdateEmail() async{
    Utility.showProgress(Get.context!,"Logging in");
    try {

      Map<String, dynamic> mData = {
        "newEmail": dialogNewEmail.text.toLowerCase().trim()
      };

      var response = await restClient.post(path: 'api/User/updateEmail', data: mData);


      Utility.hideProgress(Get.context!);
      print(Utility.CurrentStatusCode.toString());

      if (response.statusCode == 200) {
        Map<String, dynamic> mData = response.data;
        isLoading.value = true;
        Get.back();



        Utility.showSnackBar("Updated", "Email Update Successful");
        emailController.text = dialogNewEmail.text.toLowerCase();
        profileInfo.email = dialogNewEmail.text.toLowerCase();
        isLoading.value = false;

      }





    } catch (error) {

      Utility.hideProgress(Get.context!);


      Utility.showSnackBar("Unsuccessful !", error.toString());
    }
  }
}
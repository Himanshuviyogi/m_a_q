import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/dialogues/signup_otp_dilog.dart';
import 'package:m_a_q/screen/team_screen.dart';
import 'package:m_a_q/utils/common.dart';
import 'package:m_a_q/utils/common_colors.dart';

import '../api/rest_client.dart';
import '../screen/activation_screen.dart';
import '../utils/app_preferences.dart';
import '../utils/utility.dart';

class SignUpController extends GetxController{

  final emailController = TextEditingController();
  final userNameController = TextEditingController();
  final nameController = TextEditingController();
  final passController = TextEditingController();
  final referralController = TextEditingController();
  final confrimPassController = TextEditingController();
  RxBool isLoading = false.obs;
  RxBool obsecuretext = true.obs;
  final otpController = TextEditingController();
  RxBool obsecureDialoguetext = true.obs;

  bool isOtpVerified = false;

  RxBool otpVerifying = false.obs;

  RxBool isLoggingIn = false.obs;
  RxBool isSendingOtp = false.obs;
  RxBool isChangingPassword = false.obs;

  RestClient restClient = RestClient();
  String email = "";
  RxBool isReferralValid = false.obs;
  RxBool toShowCheck = false.obs;

  String checkedReferral = "";
  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    nameController.dispose();
    userNameController.dispose();
    confrimPassController.dispose();
    referralController.dispose();
    
    // TODO: implement dispose
    super.dispose();
  }

  @override
  void onInit() {
    referralController.addListener(_printLatestValue);
    super.onInit();
  }

  void checkReferral() async{
    Utility.showProgress(Get.context!,"Crea");
    String referralId =referralController.text.trim();
    try {

      Map<String, dynamic> mData = {
        "referralCode": referralId,
      };

      var response = await restClient.post(path: 'api/User/checkReferral', data: mData);


      Utility.hideProgress(Get.context!);

      if (response.statusCode == 200) {
        Map<String, dynamic> mData = response.data;
        isReferralValid.value = true;
        toShowCheck.value = false;
        checkedReferral = referralId;



      }
    } catch (error) {
      print(error);
      //isLoggingIn.value = false;
      Utility.hideProgress(Get.context!);
      if(Utility.CurrentStatusCode == 401){

        Get.dialog(Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
          elevation: 0.0,
          insetPadding: EdgeInsets.symmetric(horizontal: 10),
          backgroundColor: Colors.transparent,
          child: referralValidationMessage(error.toString()),
        ));
        return;
      }

      Utility.showSnackBar("Error !", error.toString());
    }
  }

  Widget referralValidationMessage(String message){
    return Stack(
      children: <Widget>[
        Container(
          width: MediaQuery.of(Get.context!).size.width,
          padding: const EdgeInsets.only(
              top: 18.0,
              bottom: 10
          ),
          margin: const EdgeInsets.only(top: 13.0,right: 8.0),
          decoration: BoxDecoration(
              color: Colors.grey.shade700,
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(16.0),
              boxShadow: const <BoxShadow>[
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 0.0,
                  offset: Offset(0.0, 0.0),
                ),
              ]),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const SizedBox(
                height: 15.0,
              ),
              const Align(

                  alignment: Alignment.center,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                        "Wrong Referral",
                        textAlign: TextAlign.center,
                        style:TextStyle(
                            fontSize: 22.0,
                            color: Colors.white,
                            fontWeight: FontWeight.bold

                        )),
                  )//
              ),
              SizedBox(height: 10,),
              Align(

                  alignment: Alignment.center,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                        message,
                        textAlign: TextAlign.center,
                        style:TextStyle(
                            fontSize: 16.0,
                            color: CommonColors.green,
                            fontWeight: FontWeight.bold

                        )),
                  )//
              ),


              const SizedBox(height: 14),
              Align(
                alignment: Alignment.center,
                child: ElevatedButton(
                    onPressed: (){

                      Navigator.of(Get.context!).pop();
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.yellow[800],
                        fixedSize: Size(120, 40)

                    ),
                    child:Text(
                      "Ok",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,

                      ),
                    )
                ),
              ),

            ],
          ),
        ),
        Positioned(
          right: 15,
          top: 16,
          child: GestureDetector(
            onTap: (){
              Navigator.of(Get.context!).pop();
            },
            child: const Align(
              alignment: Alignment.topRight,


              child: Icon(Icons.close, color: Colors.green),

            ),
          ),
        ),
      ],
    );
  }

  void _printLatestValue() {
   if(referralController.text.isEmpty){
     toShowCheck.value = false;
     isReferralValid.value = false;
     return;
   }
   if(referralController.text.isNotEmpty && checkedReferral != referralController.text){
     toShowCheck.value = true;
     isReferralValid.value = false;
   }
   if(checkedReferral == referralController.text){
     toShowCheck.value = false;
     isReferralValid.value = true;
   }
  }


  void login(){
    Get.back();

  }



  // String? validatePassword(String value) {
  //
  //
  //   RegExp regex1 =RegExp(r'^(?=.*?[A-Z])$');
  //   RegExp regex2 =RegExp(r'^(?=.*?[a-z])$');
  //   RegExp regex3 =RegExp(r'^(?=.*?[0-9])$');
  //
  //   RegExp regex =
  //   RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$');
  //
  //   if (value.isEmpty) {
  //     return 'Please enter password';
  //   }
  //   if(value.trim().length<6){
  //     return 'Password length is less than 6';
  //   }
  //   if (regex.hasMatch(value)) {
  //     return 'At least 1 Uppercase word is needed';
  //   }
  //   else if (!regex2.hasMatch(value)) {
  //     return 'At least 1 Lowercase word is needed';
  //   }
  //   if (!regex3.hasMatch(value)) {
  //     return 'At least 1 number is needed';
  //   }
  //   return null;
  //
  // }


  void signup() async{
    Utility.showProgress(Get.context!,"Crea");
    //String referralId =  referralController.text.isEmpty ? "c145AoRg21638015":referralController.text.trim();
    String referralId =  referralController.text.trim();
    try {
      Map<String, dynamic> mData = {
        "referBy": referralId,
        "name": nameController.text.trim(),
        "email": emailController.text.toString(),
        "userName": userNameController.text.toString(),
        "password": passController.text.toString(),
        "confirmPassword": confrimPassController.text.trim()
      };

      print("Data :  ${jsonEncode(mData)}");
      var response = await restClient.post(path: 'api/user/register', data: mData);

      // print("   Status Code : ${response.statusCode}");
      // print("   Status Message : ${response.statusMessage}");
      print(" response data  ${response}");

      Utility.hideProgress(Get.context!);

      if (response.statusCode == 200) {
        Map<String, dynamic> mData = response.data;
        String tokenId = mData['data']['tokenId'];
        String userNumber = mData['data']['email'];

        AppPreferences().setBool('isAuth', false);
        AppPreferences().setString('userToken', tokenId);
        AppPreferences().setString('userName', userNumber);
        Common.bearerToken = tokenId;
        // isLoggingIn.value = false;

        otpController.text = "";
        Get.dialog(Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
          elevation: 0.0,
          insetPadding: EdgeInsets.symmetric(horizontal: 10),
          backgroundColor: Colors.transparent,
          child: SignupOtpScreen(),
        ));
      }
    } catch (error) {
      print(error);
      //isLoggingIn.value = false;
      Utility.hideProgress(Get.context!);
      if(Utility.CurrentStatusCode == 401){

        Utility.showSnackBar("Signup failed !", error.toString());
        return;
      }

      Utility.showSnackBar("Error !", error.toString());
    }

  }


  void resendOtp() async {

    Utility.showProgress(Get.context!,"Sending Otp");

    otpVerifying.value = true;
    String email = await AppPreferences().getString('userName');
    try {
      Map<String, dynamic> mData = {
        "email": email
      };
      var response = await restClient.get(path: 'api/User/resendOTP', data: mData);

      // print("   Status Code : ${response.statusCode}");
      // print("   Status Message : ${response.statusMessage}");
      print(" response data  ${response}");
      otpVerifying.value = false;
      if (response.statusCode == 200) {
        Utility.hideProgress(Get.context);
        Utility.showSnackBar("Otp Sent", "Please check your inbox");
      }
    } catch (error) {
      Utility.hideProgress(Get.context);
      //otpVerifying.value = false;
      if (Utility.CurrentStatusCode == 401){
        otpVerifying.value = false;
        otpController.clear();
        Utility.showSnackBar("Invalid Otp !", "Try again or Resend Otp");
        return;
      }
      isLoading.value = false;
      Utility.showSnackBar("Error !", error.toString());
    }
  }

  void verifyOtp()  async {

    if(otpController.text.isEmpty || otpController.text.length< 6){
      Utility.showSnackBar("Invalid Otp", "Please enter valid otp");
      return;
    }
    otpVerifying.value = true;
    Utility.showProgress(Get.context,"Verifying Otp");
    String email = await AppPreferences().getString('userName');

    try {
      Map<String, dynamic> mData = {
        "email": email,
        "otp": otpController.text.trim(),
      };

      print("Data :  ${jsonEncode(mData)}");

      var response = await restClient.post(path: 'api/User/emailVerificationByOtp', data: mData);

      // print("   Status Code : ${response.statusCode}");
      // print("   Status Message : ${response.statusMessage}");
      print(" response data  ${response}");
      Utility.hideProgress(Get.context);
      otpVerifying.value = false;
      if (response.statusCode == 200) {
        Utility.showSnackBar("Logged in", "Otp Verified");
        AppPreferences().setBool('isAuth', true);
        gotoDashboard(2000);

        //
      }

    } catch (error) {
      Utility.hideProgress(Get.context);
      otpVerifying.value = false;
      if (Utility.CurrentStatusCode == 401){
        otpVerifying.value = false;
        otpController.clear();
        Utility.showSnackBar("Invalid Otp !", "Try again or Resend Otp");
        return;
      }
      isLoading.value = false;
      Utility.showSnackBar("Error ! ", error.toString());
    }

  }

  gotoDashboard(int mSeconds){
    Future.delayed( Duration(milliseconds: mSeconds), () {


      Get.closeAllSnackbars();

    });

    Future.delayed( Duration(milliseconds: mSeconds+100), () {

      Get.offAll(DashboardScreen());

    });
  }

  void googeSignUp(){
    print("Google sign up");
  }


  void ShowLoginOtpDialog(){
    Get.dialog(Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0.0,
      insetPadding: EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: Colors.transparent,
      child: SignupOtpScreen(),
    ));
  }




}
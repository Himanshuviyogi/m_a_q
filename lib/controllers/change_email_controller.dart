import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/activation_controller.dart';
import 'package:m_a_q/dialogues/change_password.dart';
import 'package:m_a_q/dialogues/foget_email_dilog.dart';
import 'package:m_a_q/dialogues/login_otp_dilog.dart';
import 'package:m_a_q/screen/activation_screen.dart';
import 'package:m_a_q/screen/signup_screen.dart';
import 'package:m_a_q/screen/team_screen.dart';
import 'package:m_a_q/utils/common.dart';
import 'package:m_a_q/utils/utility.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';

import '../api/rest_client.dart';
import '../utils/app_preferences.dart';
class ChangeEmailController extends GetxController{

  final emailController = TextEditingController();
  final newEmailController = TextEditingController();
  final reasonController = TextEditingController();

  RxBool isLoading = false.obs;
  String email = "";
  RestClient restClient = RestClient();


  @override
  void dispose() {
    emailController.dispose();
    newEmailController.dispose();
    reasonController.dispose();
    // TODO: implement dispose
    super.dispose();
  }





  loginUserApii() async {
    //isLoggingIn.value = false;
  //  Utility.showSnackBar( emailController.text.trim() ?? "hello",  passController.text.trim());


    Utility.showProgress(Get.context!,"Logging in");
    try {
      email = emailController.text.trim();
      Map<String, dynamic> mData = {
        "userName": emailController.text.trim(),
        "password": newEmailController.text.trim(),
      };

      print("Data :  ${jsonEncode(mData)}");
      var response = await restClient.post(path: 'api/User/login', data: mData);

      // print("   Status Code : ${response.statusCode}");
      // print("   Status Message : ${response.statusMessage}");
      print(" response data  ${response}");

      Utility.hideProgress(Get.context!);
      print(Utility.CurrentStatusCode.toString());

      if (response.statusCode == 200) {
        Map<String, dynamic> mData = response.data;
        String tokenId = mData['data']['tokenId'];
        String userNumber = mData['data']['email'];

        AppPreferences().setBool('isAuth', false);
        AppPreferences().setString('userToken', tokenId);
        AppPreferences().setString('userName', userNumber);
        Common.bearerToken = tokenId;


        Get.dialog(Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
          elevation: 0.0,
          insetPadding: EdgeInsets.symmetric(horizontal: 10),
          backgroundColor: Colors.transparent,
          child: LoginOtpScreen(),
        ));




        //
      }





    } catch (error) {
      print(error);
      //isLoggingIn.value = false;
      Utility.hideProgress(Get.context!);
      if(Utility.CurrentStatusCode == 401){

        Utility.showSnackBar("Login failed !", error.toString());
        return;
      }

      Utility.showSnackBar("Login error", error.toString());
    }
  }
  @override
  void onInit() async {




    super.onInit();
  }

  void goToSignup(){
    Get.to(() => SignupScreen());

  }


  void changeEmailRequest (BuildContext context) async{
    Utility.showProgress(context, "message");


    try {
      Map<String, dynamic> inputValue = {
        "oldEmail": emailController.text.toLowerCase().trim(),
        "newEmail": newEmailController.text.toLowerCase().trim(),
        "reason": reasonController.text
      };


      var response = await restClient.post(path: 'api/User/changeEmailRequestByUser', data: inputValue);
      Utility.hideProgress(context);

      if (response.statusCode == 200) {
        Get.back();
        showSuccessDialog("Email change request sent successfully");

        //
      }

    } catch (error) {
      Utility.hideProgress(Get.context);

      Utility.showSnackBar("Unsuccessful !", error.toString());
    }
  }

  showSuccessDialog(String message) async {
    Get.dialog(Dialog(

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0.0,
      insetPadding: EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: Colors.transparent,
      child: Container(
        width: MediaQuery.of(Get.context!).size.width,
        padding: const EdgeInsets.only(
            top: 18.0,
            bottom: 20
        ),
        margin: const EdgeInsets.only(top: 13.0,right: 8.0),
        decoration: BoxDecoration(
            color: Colors.grey.shade900,
            shape: BoxShape.rectangle,
            border: Border.all(color: Colors.white.withOpacity(.4)),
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
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const SizedBox(
              height: 15.0,
            ),
            Align(

                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Text(
                      message,
                      textAlign: TextAlign.center,
                      style:TextStyle(
                          fontSize: 20.0,
                          color: Colors.white,
                          fontWeight: FontWeight.bold

                      )),
                )//
            ),


            const SizedBox(height: 18.0),
            Align(
              alignment: Alignment.center,
              child: ElevatedButton(
                  onPressed: (){

                    Get.back(closeOverlays: true);

                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,
                      fixedSize: Size(160, 50)

                  ),
                  child:  const Text(
                    "Ok",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,

                    ),
                  ) ),
            ),
          ],
        ),
      ),
    ),
        barrierColor: Colors.black.withOpacity(.9)
    );
  }


  showForgotPasswordDialogue(BuildContext context){



    Get.dialog(Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0.0,
      insetPadding: EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: Colors.transparent,
      child: ForgetEmailDialog(),
    ));
  }







  gotoDashboard(int mSeconds){
    Future.delayed( Duration(milliseconds: mSeconds), () {


      Get.closeAllSnackbars();

    });

    Future.delayed( Duration(milliseconds: mSeconds+100), () {

      Get.to(() =>DashboardScreen());

    });
  }



  // void changePassword(BuildContext context) async {
  //
  //
  //   isChangingPassword.value = true;
  //  // Utility.showProgress(Get.context,"Verifying Otp");
  //   String email = "";
  //   if(isForgotPassword){
  //     email = dialogEmailController.text.trim().toLowerCase();
  //   }else{
  //     email = await AppPreferences().getString('userName');
  //   }
  //
  //
  //   try {
  //     Map<String, dynamic> mData = {
  //       "email": "user@example.com",
  //       "newPassword": dialogPasswordController.text.trim(),
  //       "confirmPassword": dialogConfirmPasswordController.text.trim(),
  //     };
  //
  //
  //     var response = await restClient.post(path: 'api/User/changePassword', data: mData);
  //
  //     isChangingPassword.value = false;
  //     if (response.statusCode == 200) {
  //
  //         Utility.showSnackBar(" Password changed successfully", "Please login now");
  //         Navigator.of(context).pop();
  //
  //
  //       //
  //     }
  //
  //   } catch (error) {
  //     //Navigator.of(context).pop();
  //
  //     isChangingPassword.value = false;
  //     if (Utility.CurrentStatusCode == 401){
  //
  //       Utility.showSnackBar("Internal issue .", "Try again or Resend Otp");
  //       return;
  //     }
  //     isLoading.value = false;
  //     Utility.showSnackBar("Login error", error.toString());
  //   }
  //
  // }






}
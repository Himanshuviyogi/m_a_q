import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/activation_controller.dart';
import 'package:m_a_q/dialogues/change_password.dart';
import 'package:m_a_q/dialogues/foget_email_dilog.dart';
import 'package:m_a_q/dialogues/login_otp_dilog.dart';
import 'package:m_a_q/dialogues/security_otp_dilog.dart';
import 'package:m_a_q/screen/activation_screen.dart';
import 'package:m_a_q/screen/signup_screen.dart';
import 'package:m_a_q/screen/team_screen.dart';
import 'package:m_a_q/screen/withdraw_history_page.dart';
import 'package:m_a_q/utils/common.dart';
import 'package:m_a_q/utils/utility.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';

import '../api/rest_client.dart';
import '../utils/app_preferences.dart';
class SecurityPageController extends GetxController{

  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  RxBool isLoading = false.obs;
  String email = "";
  RestClient restClient = RestClient();
  RxBool obsecuretext = true.obs;

  final  otpController =TextEditingController();

  RxBool otpVerifying =false.obs;


  // @override
  // void dispose() {
  //
  //
  //   // TODO: implement dispose
  //   super.dispose();
  //   passwordController.dispose();
  //   confirmPasswordController.dispose();
  // }

  @override
  void dispose() {
    passwordController.dispose();
    // ignore: avoid_print
    print('Dispose used');
    super.dispose();
  }


  @override
  void onInit() {
    passwordController.clear();
    confirmPasswordController.clear();
    otpController.clear();
    super.onInit();

  }




  void setSecurityPassword() async {



    Utility.showProgress(Get.context!,"Logging in");
    try {

      Map<String, dynamic> mData = {
        "transactionPassword": passwordController.text,
        "confirmTransactionPassword": confirmPasswordController.text,
        "otp": otpController.text
      };

      var response = await restClient.post(path: 'api/User/setTransactionPassword', data: mData);


      Utility.hideProgress(Get.context!);
      print(Utility.CurrentStatusCode.toString());

      if (response.statusCode == 200) {
        Map<String, dynamic> mData = response.data;



        Get.dialog(Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
          elevation: 0.0,
          insetPadding: EdgeInsets.symmetric(horizontal: 10),
          backgroundColor: Colors.transparent,
          child: passwordSaveDialog(),
        ));

      }





    } catch (error) {

      Utility.hideProgress(Get.context!);


      Utility.showSnackBar("Unsuccessful !", error.toString());
    }
  }

  void sendOtp() async {

    Utility.showProgress(Get.context!,"Sending Otp");

    try {
      Map<String, dynamic> mData = {
        "email": Common.emailId
      };
      var response = await restClient.get(path: 'api/User/resendOTP', data: mData);

      otpVerifying.value = false;
      Utility.hideProgress(Get.context);
      if (response.statusCode == 200) {
        ShowSecurityOtpDialog();
      }
    } catch (error) {
      Utility.hideProgress(Get.context);
      //otpVerifying.value = false;
      // if (Utility.CurrentStatusCode == 400){
      //
      //
      //   Utility.showSnackBar("Invalid Email.", "please enter right email");
      //   return;
      // }
      isLoading.value = false;
      Utility.showSnackBar("Login error", error.toString());
    }
  }




  Widget passwordSaveDialog(){
    return Container(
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
          const Align(

              alignment: Alignment.center,
              child: Padding(
                padding: EdgeInsets.all(10.0),
                child: Text(
                    "Transaction Password saved successfully .",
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
                  passwordController.clear();
                  confirmPasswordController.clear();
                  otpController.clear();
                  Get.back(
                    closeOverlays: true
                  );
                  //Get.off(WithdrawHistoryPage());

                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,
                    fixedSize: Size(160, 50)

                ),
                child:  const Text(
                  "Go Back",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,

                  ),
                ) ),
          ),
        ],
      ),
    );
  }


  void ShowSecurityOtpDialog(){

    Get.dialog(Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0.0,
      insetPadding: EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: Colors.transparent,
      child: SecurityOtpScreen(),
    ));
  }











  gotoDashboard(int mSeconds){
    Future.delayed( Duration(milliseconds: mSeconds), () {


      Get.closeAllSnackbars();

    });

    Future.delayed( Duration(milliseconds: mSeconds+100), () {

      Get.back();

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
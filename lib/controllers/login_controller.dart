import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/activation_controller.dart';
import 'package:m_a_q/dialogues/change_password.dart';
import 'package:m_a_q/dialogues/foget_email_dilog.dart';
import 'package:m_a_q/dialogues/login_otp_dilog.dart';
import 'package:m_a_q/screen/activation_screen.dart';
import 'package:m_a_q/screen/change_email_screen.dart';
import 'package:m_a_q/screen/signup_screen.dart';
import 'package:m_a_q/screen/team_screen.dart';
import 'package:m_a_q/utils/common.dart';
import 'package:m_a_q/utils/utility.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';

import '../api/rest_client.dart';
import '../utils/app_preferences.dart';
class LoginController extends GetxController{

  final emailController = TextEditingController();
  final dialogEmailController = TextEditingController();
  final dialogPasswordController = TextEditingController();
  final dialogConfirmPasswordController = TextEditingController();
  final otpController = TextEditingController();
  final passController = TextEditingController();
  RxBool isLoading = false.obs;
  RxBool obsecuretext = true.obs;
  RxBool obsecureDialoguetext = true.obs;
  
  bool isOtpVerified = false;

  RxBool otpVerifying = false.obs;

  RxBool isLoggingIn = false.obs;
  RxBool isSendingOtp = false.obs;
  RxBool isChangingPassword = false.obs;

  RestClient restClient = RestClient();
  String email = "";

  bool isForgotPassword = false;

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    // TODO: implement dispose
    super.dispose();
  }





  loginUserApii() async {
    //isLoggingIn.value = false;
  //  Utility.showSnackBar( emailController.text.trim() ?? "hello",  passController.text.trim());


    Utility.showProgress(Get.context!,"Logging in");
    isForgotPassword = false;
    try {
      email = emailController.text.trim();
      Map<String, dynamic> mData = {
        "email": "imhimanshuviyogi@gmail.com","password": "12345678"
      };

      print("Data :  ${jsonEncode(mData)}");
      var response = await restClient.post(path: 'login', data: mData);

      // print("   Status Code : ${response.statusCode}");
      // print("   Status Message : ${response.statusMessage}");
      print(" response data  ${response}");

      Utility.hideProgress(Get.context!);
      print(Utility.CurrentStatusCode.toString());

      if (response.statusCode == 200) {
        Map<String, dynamic> mData = response.data;
       //  String tokenId = mData['data']['tokenId'];
       //  String userNumber = mData['data']['email'];
       //
       //  AppPreferences().setBool('isAuth', false);
       //  AppPreferences().setString('userToken', tokenId);
       //  AppPreferences().setString('userName', userNumber);
       //  Common.bearerToken = tokenId;
       // // isLoggingIn.value = false;
       //
       //  otpController.text = "";

        // Get.dialog(Dialog(
        //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
        //   elevation: 0.0,
        //   insetPadding: EdgeInsets.symmetric(horizontal: 10),
        //   backgroundColor: Colors.transparent,
        //   child: LoginOtpScreen(),
        // ));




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
    otpController.clear();
    otpVerifying.value = false;


    super.onInit();
  }

  void goToSignup(){
    Get.to(() => SignupScreen());

  }
  void goToChangeEmail(){
    Get.to(() => ChangeEmailScreen());

  }

  void googleSignUp(){

    //ShowLoginOtpDialog();
  }


  void ShowLoginOtpDialog(){
    otpController.clear();
    Get.dialog(Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0.0,
      insetPadding: EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: Colors.transparent,
      child: LoginOtpScreen(),
    ));
  }



  showForgotPasswordDialogue(BuildContext context){

    dialogEmailController.clear();
    isSendingOtp.value = false;

    Get.dialog(Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0.0,
      insetPadding: EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: Colors.transparent,
      child: ForgetEmailDialog(),
    ));
  }






  // Widget ChangePasswordContent(BuildContext context) {
  //   return Container(
  //     padding: EdgeInsets.only(bottom: 10),
  //
  //
  //
  //     child: Stack(
  //       children: <Widget>[
  //         Container(
  //           width: MediaQuery.of(context).size.width,
  //           padding: const EdgeInsets.only(
  //             top: 18.0,
  //             bottom: 20
  //           ),
  //           margin: const EdgeInsets.only(top: 13.0,right: 8.0),
  //           decoration: BoxDecoration(
  //               color: Colors.grey.shade700,
  //               shape: BoxShape.rectangle,
  //               borderRadius: BorderRadius.circular(16.0),
  //               boxShadow: const <BoxShadow>[
  //                 BoxShadow(
  //                   color: Colors.black26,
  //                   blurRadius: 0.0,
  //                   offset: Offset(0.0, 0.0),
  //                 ),
  //               ]),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             crossAxisAlignment: CrossAxisAlignment.stretch,
  //             children: <Widget>[
  //               const SizedBox(
  //                 height: 15.0,
  //               ),
  //               Align(
  //
  //                   alignment: Alignment.centerLeft,
  //                   child: Padding(
  //                     padding: EdgeInsets.all(10.0),
  //                     child: GestureDetector(
  //                       onTap:onSendOtp,
  //                       child: const Text(
  //                           "Change Password",
  //                           style:TextStyle(
  //                               fontSize: 26.0,
  //                               color: Colors.white,
  //                               fontWeight: FontWeight.bold
  //
  //                           )),
  //                     ),
  //                   )//
  //               ),
  //               Padding(
  //                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
  //                 child:TextFormField(
  //                     keyboardType: TextInputType.emailAddress,
  //                     validator: (value) {
  //                       if (dialogPasswordController.text.isEmpty) {
  //                         return 'Password is required';
  //                       }
  //                     },
  //                     style:const TextStyle(
  //                         color: Colors.white,
  //                         fontWeight: FontWeight.bold
  //                     ),
  //                     controller: dialogPasswordController,
  //                     obscureText:obsecureDialoguetext.value,
  //                     decoration:  InputDecoration(
  //                       labelText: "Password",
  //                       labelStyle: TextStyle(
  //                           color: Colors.white.withOpacity(.5),
  //                           fontWeight: FontWeight.bold
  //                       ),
  //
  //                       suffixIcon:  IconButton(
  //                           onPressed: () {
  //                             print(obsecureDialoguetext.value);
  //
  //                             obsecureDialoguetext.value =
  //                             !obsecureDialoguetext.value;
  //                           },
  //                           icon: Icon(obsecureDialoguetext.value
  //                               ? Icons.visibility_off_outlined
  //                               : Icons.visibility)),
  //
  //                       prefixIcon: Icon(Icons.lock,color: Colors.grey.shade500,),
  //                       enabledBorder: UnderlineInputBorder(
  //                         borderSide: BorderSide(
  //                           width: 1, //<-- SEE HERE
  //                           color: Colors.grey.shade500,
  //                         ),
  //                       ),
  //                       focusedBorder: UnderlineInputBorder(
  //                         borderSide: BorderSide(
  //                           width: 1, //<-- SEE HERE
  //                           color: Colors.yellow.shade500,
  //
  //                         ),
  //                       ),
  //                     )),
  //               ),
  //               Padding(
  //                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
  //                 child:TextFormField(
  //                     keyboardType: TextInputType.emailAddress,
  //                     validator: (value) {
  //                       if (dialogPasswordController.text !=dialogConfirmPasswordController.text ) {
  //                         return 'Password is not matching';
  //                       }
  //                     },
  //                     style:const TextStyle(
  //                         color: Colors.white,
  //                         fontWeight: FontWeight.bold
  //                     ),
  //                     controller: dialogConfirmPasswordController,
  //                     obscureText:obsecureDialoguetext.value,
  //                     decoration:  InputDecoration(
  //                       labelText: "Confirm Password",
  //                       labelStyle: TextStyle(
  //                           color: Colors.white.withOpacity(.5),
  //                           fontWeight: FontWeight.bold
  //                       ),
  //
  //                       suffixIcon:  IconButton(
  //                           onPressed: () {
  //                             print(obsecureDialoguetext.value);
  //
  //                             obsecureDialoguetext.value =
  //                             !obsecureDialoguetext.value;
  //                           },
  //                           icon: Icon(obsecureDialoguetext.value
  //                               ? Icons.visibility_off_outlined
  //                               : Icons.visibility)),
  //
  //                       prefixIcon: Icon(Icons.lock,color: Colors.grey.shade500,),
  //                       enabledBorder: UnderlineInputBorder(
  //                         borderSide: BorderSide(
  //                           width: 1, //<-- SEE HERE
  //                           color: Colors.grey.shade500,
  //                         ),
  //                       ),
  //                       focusedBorder: UnderlineInputBorder(
  //                         borderSide: BorderSide(
  //                           width: 1, //<-- SEE HERE
  //                           color: Colors.yellow.shade500,
  //
  //                         ),
  //                       ),
  //                     )),
  //               ),
  //               const SizedBox(height: 24.0),
  //               Align(
  //                 alignment: Alignment.center,
  //                 child: ElevatedButton(
  //                     onPressed: (){
  //                       Navigator.pop(context);
  //                     },
  //                     style: ElevatedButton.styleFrom(
  //                         backgroundColor: Colors.pink,
  //                         fixedSize: Size(140, 50)
  //
  //                     ),
  //                     child: const Text(
  //                       "Change",
  //                       style: TextStyle(
  //                         fontWeight: FontWeight.bold,
  //                         fontSize: 22,
  //
  //                       ),
  //                     )),
  //               ),
  //             ],
  //           ),
  //         ),
  //         Positioned(
  //           right: 15,
  //           top: 16,
  //           child: GestureDetector(
  //             onTap: (){
  //               Navigator.of(context).pop();
  //             },
  //             child: const Align(
  //               alignment: Alignment.topRight,
  //
  //
  //               child: Icon(Icons.close, color: Colors.green),
  //
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  //
  //
  // Widget forgetDialogContent(BuildContext context) {
  //   return Container(
  //
  //
  //
  //     child: Stack(
  //       children: <Widget>[
  //         Container(
  //           width: MediaQuery.of(context).size.width,
  //           padding: const EdgeInsets.only(
  //             top: 18.0,
  //           ),
  //           height: 250,
  //           margin: const EdgeInsets.only(top: 13.0,right: 8.0),
  //           decoration: BoxDecoration(
  //               color: Colors.grey.shade700,
  //               shape: BoxShape.rectangle,
  //               borderRadius: BorderRadius.circular(16.0),
  //               boxShadow: const <BoxShadow>[
  //                 BoxShadow(
  //                   color: Colors.black26,
  //                   blurRadius: 0.0,
  //                   offset: Offset(0.0, 0.0),
  //                 ),
  //               ]),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             crossAxisAlignment: CrossAxisAlignment.stretch,
  //             children: <Widget>[
  //               const SizedBox(
  //                 height: 15.0,
  //               ),
  //               Align(
  //
  //                 alignment: Alignment.centerLeft,
  //                   child: Padding(
  //                     padding: EdgeInsets.all(10.0),
  //                     child: GestureDetector(
  //                       onTap:onSendOtp,
  //                       child: const Text(
  //                           "Forget Password",
  //                           style:TextStyle(
  //                               fontSize: 26.0,
  //                               color: Colors.white,
  //                               fontWeight: FontWeight.bold
  //
  //                           )),
  //                     ),
  //                   )//
  //               ),
  //               Padding(
  //                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
  //                 child: TextFormField(
  //                     keyboardType: TextInputType.emailAddress,
  //                     controller: dialogEmailController,
  //                     validator: (value) {
  //                       if (dialogEmailController.text.isEmpty) {
  //                         return 'Email is required';
  //                       }
  //                     },
  //                     style:const TextStyle(
  //                         color: Colors.white,
  //                         fontWeight: FontWeight.bold
  //                     ),
  //                     decoration:  InputDecoration(
  //                       labelText: "Email ID",
  //                       labelStyle: TextStyle(
  //                           color: Colors.white.withOpacity(.5),
  //                           fontWeight: FontWeight.bold
  //                       ),
  //                       focusedBorder: UnderlineInputBorder(
  //                         borderSide: BorderSide(
  //                           width: 1, //<-- SEE HERE
  //                           color: Colors.yellow.shade500,
  //
  //                         ),
  //                       ),
  //                       prefixIcon: Icon(Icons.alternate_email,color: Colors.grey.shade500,),
  //                       enabledBorder: UnderlineInputBorder(
  //                         borderSide: BorderSide(
  //                           width: 1, //<-- SEE HERE
  //                           color: Colors.grey.shade500,
  //                         ),
  //                       ),
  //                     )
  //                 ),
  //               ),
  //               const SizedBox(height: 24.0),
  //               Align(
  //                 alignment: Alignment.center,
  //                 child: ElevatedButton(
  //                     onPressed: (){
  //                       Navigator.pop(context);
  //                     },
  //                     style: ElevatedButton.styleFrom(
  //                         backgroundColor: Colors.pink,
  //                         fixedSize: Size(140, 50)
  //
  //                     ),
  //                     child: const Text(
  //                       "Send Otp",
  //                       style: TextStyle(
  //                         fontWeight: FontWeight.bold,
  //                         fontSize: 22,
  //
  //                       ),
  //                     )),
  //               ),
  //             ],
  //           ),
  //         ),
  //         Positioned(
  //           right: 15,
  //           top: 16,
  //           child: GestureDetector(
  //             onTap: (){
  //               Navigator.of(context).pop();
  //             },
  //             child: const Align(
  //               alignment: Alignment.topRight,
  //
  //
  //                 child: Icon(Icons.close, color: Colors.green),
  //
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  // Widget otpContent(BuildContext context) {
  //   return Container(
  //
  //
  //
  //     child: Stack(
  //       children: <Widget>[
  //         Container(
  //           width: MediaQuery.of(context).size.width,
  //           padding: const EdgeInsets.only(
  //             top: 18.0,
  //           ),
  //           height: 250,
  //           margin: const EdgeInsets.only(top: 13.0,right: 8.0),
  //           decoration: BoxDecoration(
  //               color: Colors.grey.shade700,
  //               shape: BoxShape.rectangle,
  //               borderRadius: BorderRadius.circular(16.0),
  //               boxShadow: const <BoxShadow>[
  //                 BoxShadow(
  //                   color: Colors.black26,
  //                   blurRadius: 0.0,
  //                   offset: Offset(0.0, 0.0),
  //                 ),
  //               ]),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             crossAxisAlignment: CrossAxisAlignment.stretch,
  //             children: <Widget>[
  //               const SizedBox(
  //                 height: 15.0,
  //               ),
  //               Align(
  //
  //                 alignment: Alignment.centerLeft,
  //                   child: Padding(
  //                     padding: EdgeInsets.all(10.0),
  //                     child: GestureDetector(
  //                       onTap:onSendOtp,
  //                       child: const Text(
  //                           "Otp",
  //                           style:TextStyle(
  //                               fontSize: 26.0,
  //                               color: Colors.white,
  //                               fontWeight: FontWeight.bold
  //
  //                           )),
  //                     ),
  //                   )//
  //               ),
  //               Column(
  //                 children: [
  //
  //                   Padding(
  //                     padding: const EdgeInsets.only(
  //                         left: 10.0, top: 5.0, bottom: 10.0, right: 10.0),
  //                     child: PinCodeTextField(
  //                       autofocus: true,
  //                       controller: otpController,
  //                       hideCharacter: false,
  //                       highlight: true,
  //                       pinBoxBorderWidth: 0.5,
  //                       highlightColor: Colors.black,
  //                       defaultBorderColor: Colors.grey,
  //                       pinBoxRadius: 10,
  //                       hasTextBorderColor: Colors.pinkAccent,
  //                       keyboardType: TextInputType.number,
  //                       maskCharacter: '*',
  //                       maxLength: 6,
  //                       pinBoxWidth: MediaQuery.of(context).size.width/8,
  //                       pinBoxHeight: MediaQuery.of(context).size.width/8,
  //                       pinBoxDecoration:
  //                       ProvidedPinBoxDecoration.defaultPinBoxDecoration,
  //                       pinTextStyle:
  //                       TextStyle(fontSize: 22.0, color: Colors.grey),
  //                       onTextChanged: (value) {},
  //                     ),
  //                   ),
  //
  //
  //                 ],
  //               ),
  //               const SizedBox(height: 24.0),
  //               Align(
  //                 alignment: Alignment.center,
  //                 child: ElevatedButton(
  //                     onPressed: (){
  //                       Navigator.pop(context);
  //                     },
  //                     style: ElevatedButton.styleFrom(
  //                         backgroundColor: Colors.pink,
  //                         fixedSize: Size(140, 50)
  //
  //                     ),
  //                     child: const Text(
  //                       "submit",
  //                       style: TextStyle(
  //                         fontWeight: FontWeight.bold,
  //                         fontSize: 22,
  //
  //                       ),
  //                     )),
  //               ),
  //             ],
  //           ),
  //         ),
  //         Positioned(
  //           right: 15,
  //           top: 16,
  //           child: GestureDetector(
  //             onTap: (){
  //               Navigator.of(context).pop();
  //             },
  //             child: const Align(
  //               alignment: Alignment.topRight,
  //
  //
  //                 child: Icon(Icons.close, color: Colors.green),
  //
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  void resendOtp() async {

    Utility.showProgress(Get.context!,"Sending Otp");

    otpVerifying.value = true;
     String email = await AppPreferences().getString('userName');
     if(isForgotPassword){
       email = dialogEmailController.text.trim().toLowerCase();
     }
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
        Utility.showSnackBar("Invalid OtP.", "Try again or Resend Otp");
        return;
      }
      isLoading.value = false;
      Utility.showSnackBar("Login error", error.toString());
    }
  }

  void sendOtp() async {
    Get.back();

    Utility.showProgress(Get.context!,"Sending Otp");

    isSendingOtp.value = true;
    isForgotPassword = true;
    String email =dialogEmailController.text.trim().toLowerCase();
    try {
      Map<String, dynamic> mData = {
        "email": email
      };
      var response = await restClient.get(path: 'api/User/resendOTP', data: mData);

      // print("   Status Code : ${response.statusCode}");
      // print("   Status Message : ${response.statusMessage}");
      print(" response data  ${response}");
      otpVerifying.value = false;
      Utility.hideProgress(Get.context);
      if (response.statusCode == 200) {

        ShowLoginOtpDialog();

        //Utility.showSnackBar("Otp Sent", "Please check your inbox");


      }
    } catch (error) {
      Utility.hideProgress(Get.context);
      //otpVerifying.value = false;
      if (Utility.CurrentStatusCode == 400){

        dialogEmailController.clear();
        Utility.showSnackBar("Invalid Email.", "please enter right email");
        return;
      }
      isLoading.value = false;
      Utility.showSnackBar("Login error", error.toString());
    }
  }

 void verifyOtp()  async {

    if(otpController.text.isEmpty || otpController.text.length< 6){
      Utility.showSnackBar("Invalid Otp", "Please enter valid otp");
      return;
    }
    otpVerifying.value = true;
    Utility.showProgress(Get.context,"Verifying Otp");
    String email = "";
    if(isForgotPassword){
      email = dialogEmailController.text.trim().toLowerCase();
    }else{
      email = await AppPreferences().getString('userName');
    }


    try {
      Map<String, dynamic> mData = {
        "email": email,
        "otp": otpController.text.trim(),
      };


      var response = await restClient.post(path: 'api/User/emailVerificationByOtp', data: mData);

      // print("   Status Code : ${response.statusCode}");
      // print("   Status Message : ${response.statusMessage}");
      print(" response data  ${response}");
      Utility.hideProgress(Get.context);
      otpVerifying.value = false;
      if (response.statusCode == 200) {
        if(isForgotPassword){
          showChangePasswordDialogue();
        }
        else{
          Utility.showSnackBar("Logged in", "Otp Verified");
          AppPreferences().setBool('isAuth', true);
          gotoDashboard(2000);
        }

        //
      }

    } catch (error) {
      Utility.hideProgress(Get.context);
      otpVerifying.value = false;
      if (Utility.CurrentStatusCode == 401){
        otpVerifying.value = false;
        otpController.clear();
        Utility.showSnackBar("Invalid Otp.", "Try again or Resend Otp");
        return;
      }
      isLoading.value = false;
      Utility.showSnackBar("Login error", error.toString());
    }

  }

  gotoDashboard(int mSeconds){

    emailController.clear();
    passController.clear();
    dialogPasswordController.clear();
    dialogEmailController.clear();
    Future.delayed( Duration(milliseconds: mSeconds), () {


      Get.closeAllSnackbars();

    });

    Future.delayed( Duration(milliseconds: mSeconds+100), () {

      Get.offAll(() =>DashboardScreen());

    });
  }


  void showChangePasswordDialogue() {
    Navigator.of(Get.context!).pop();
    dialogConfirmPasswordController.clear();
    dialogPasswordController.clear();
    Get.dialog(Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0.0,
      insetPadding: EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: Colors.transparent,
      child: ChangePasswordDialoge(),
    ));
  }

  void changePassword(BuildContext context) async {


    isChangingPassword.value = true;
   // Utility.showProgress(Get.context,"Verifying Otp");
    String email = "";
    if(isForgotPassword){
      email = dialogEmailController.text.trim().toLowerCase();
    }else{
      email = await AppPreferences().getString('userName');
    }



    try {
      Map<String, dynamic> mData = {
        "email": email.toLowerCase().trim(),
        "newPassword": dialogPasswordController.text.trim(),
        "confirmPassword": dialogConfirmPasswordController.text.trim(),
      };



      var response = await restClient.post(path: 'api/User/changePassword', data: mData);

      isChangingPassword.value = false;
      if (response.statusCode == 200) {

          Utility.showSnackBar(" Password changed successfully", "Please login now");
          Navigator.of(context).pop();


        //
      }

    } catch (error) {
      //Navigator.of(context).pop();

      isChangingPassword.value = false;
      if (Utility.CurrentStatusCode == 401){

        Utility.showSnackBar("Internal issue .", "Try again or Resend Otp");
        return;
      }
      isLoading.value = false;
      Utility.showSnackBar("Login error", error.toString());
    }

  }


//
// Future showForgettDialogt(BuildContext context){
//
//   return Get.dialog(Dialog(
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
//     elevation: 0.0,
//     backgroundColor: Colors.transparent,
//     child: dialogContentt(context),
//   ));
//
//
//
//
//
// }
// Widget dialogContentt(BuildContext context) {
//   return Container(
//     margin: EdgeInsets.only(left: 0.0,right: 0.0),
//     child: Stack(
//       children: <Widget>[
//         Container(
//           padding: EdgeInsets.only(
//             top: 18.0,
//           ),
//           margin: EdgeInsets.only(top: 13.0,right: 8.0),
//           decoration: BoxDecoration(
//               color: Colors.red,
//               shape: BoxShape.rectangle,
//               borderRadius: BorderRadius.circular(16.0),
//               boxShadow: <BoxShadow>[
//                 BoxShadow(
//                   color: Colors.black26,
//                   blurRadius: 0.0,
//                   offset: Offset(0.0, 0.0),
//                 ),
//               ]),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: <Widget>[
//               SizedBox(
//                 height: 20.0,
//               ),
//               Center(
//                   child: Padding(
//                     padding: const EdgeInsets.all(10.0),
//                     child: new Text("Sorry please try \n again tomorrow", style:TextStyle(fontSize: 30.0,color: Colors.white)),
//                   )//
//               ),
//               SizedBox(height: 24.0),
//               InkWell(
//                 child: Container(
//                   padding: EdgeInsets.only(top: 15.0,bottom:15.0),
//                   decoration: BoxDecoration(
//                     color:Colors.white,
//                     borderRadius: BorderRadius.only(
//                         bottomLeft: Radius.circular(16.0),
//                         bottomRight: Radius.circular(16.0)),
//                   ),
//                   child:  Text(
//                     "OK",
//                     style: TextStyle(color: Colors.blue,fontSize: 25.0),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//                 onTap:(){
//                   Navigator.pop(context);
//                 },
//               )
//             ],
//           ),
//         ),
//         Positioned(
//           right: 0.0,
//           child: GestureDetector(
//             onTap: (){
//               Navigator.of(context).pop();
//             },
//             child: Align(
//               alignment: Alignment.topRight,
//               child: CircleAvatar(
//                 radius: 14.0,
//                 backgroundColor: Colors.white,
//                 child: Icon(Icons.close, color: Colors.red),
//               ),
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }
//
//
//
//
// _displayDialog(BuildContext context) async {
//   return showDialog(
//       barrierDismissible: true,
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text('TextField AlertDemo'),
//           content: TextField(
//             //controller: _textFieldController,
//             decoration: InputDecoration(hintText: "TextField in Dialog"),
//           ),
//           actions: <Widget>[
//             new TextButton(
//               child: new Text('SUBMIT'),
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//             )
//           ],
//         );
//       });
// }
//
// Future<void> _showMyDialog(BuildContext context) async {
//   return showDialog<void>(
//     context: context,
//     barrierDismissible: true, // user must tap button!
//     builder: (BuildContext context) {
//       return AlertDialog(
//         title: const Text('AlertDialog Title'),
//         content:  SingleChildScrollView(
//           child: ListBody(
//             children: const <Widget>[
//               Text('This is a demo alert dialog.'),
//               Text('Would you like to approve of this message?'),
//             ],
//           ),
//         ),
//         actions: <Widget>[
//           TextButton(
//             child: const Text('Approve'),
//             onPressed: () {
//               Navigator.of(context).pop();
//             },
//           ),
//         ],
//       );
//     },
//   );
// }



}
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/api/rest_client.dart';
import 'package:m_a_q/screen/login_screen.dart';
import 'package:m_a_q/screen/team_screen.dart';
import '../dialogues/login_otp_dilog.dart';
import '../utils/app_preferences.dart';
import '../utils/common.dart';
import '../utils/utility.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();


}

class _SplashScreenState extends State<SplashScreen> {
  bool isAuth = false;
  @override
  void initState() {
    super.initState();

    navigateToHome();

    //loginUserApii();

    


  }

  loginUserApii() async {
    //isLoggingIn.value = true;
    RestClient restClient = RestClient();



    Utility.showProgress(Get.context!,"Logging in");
    try {

      Map<String, dynamic> mData = {
        "userName": "adminn@example.com",
        "password": "Test@123",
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
        // isLoggingIn.value = false;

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

  navigateToHome() async {
    isAuth = await AppPreferences().getBool('isAuth');
    Common.bearerToken = await AppPreferences().getString('userToken');
    Future.delayed(const Duration(milliseconds: 2000),(){
      if(isAuth) {
        Get.off(()=>const DashboardScreen());
      }else{
        Get.off(()=> const LoginScreen());
      }

  });}
  
  
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Image.asset("assets/images/maq.png",
          width: 150,

        )
      ),
    );
  }
}

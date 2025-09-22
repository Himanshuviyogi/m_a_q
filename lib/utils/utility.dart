import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:m_a_q/screen/login_screen.dart';
import 'package:m_a_q/utils/app_preferences.dart';
import 'package:m_a_q/utils/common_colors.dart';
class Utility{
  static String bearerToken = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1bmlxdWVfbmFtZSI6InVzZXJAZXhhbXBsZS5jb20iLCJuYmYiOjE2OTUzNzY0NDYsImV4cCI6MTY5NTk4MTI0NiwiaWF0IjoxNjk1Mzc2NDQ2fQ.FRkv6F5pMv42FQBb-iFlanr69ypGS0upjv4pj8cJgJU";
  static int CurrentStatusCode = 0;
  static const IconData done = IconData(0xe1f6, fontFamily: 'MaterialIcons');
  static bool isUpdate = false;

  static String? validatePasswordd(String value) {
    RegExp regex =
    RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9]).{6,}$');
    if (value.isEmpty) {
      return 'Please enter password';
    } else {
      if (!regex.hasMatch(value)) {
        return 'Password should contain uppercase,lowercase and digit ';
      } else {
        return null;
      }
    }
  }

  static String convertDate(String date){
    var parsedDate = DateTime.parse(date);
    var newDate = DateFormat('yyyy-MM-dd').format(parsedDate);

    return newDate;

  }

  static void showProgress(BuildContext? context, String message){
    if(context == null) return;
    showDialog(context: context, builder: (context){

      return Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          
        ],
      ));
    },
      barrierDismissible: false,
      barrierLabel: message
    );

  }

  static void showLogoutConfirmationDialog() {
    Get.defaultDialog(
      barrierDismissible: true,
      title: "Logout",
      content: Text("Are you sure you want to logout?"),
      actions: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            fixedSize: Size(90, 40),
            backgroundColor:
            CommonColors.yellowColor, // Set the desired background color
          ),
          onPressed: () => Get.back(result: false), // Cancel button
          child: Text("No"),
        ),
        SizedBox(
          width: 30.0,
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            fixedSize: Size(90, 40),
            backgroundColor:
            CommonColors.yellowColor, // Set the desired background color
          ),
           // Cancel button

          onPressed: () {
            Get.back(result: true);
            Utility.logout();
          }, //Get.back(result: true), // Logout button
          child: Text("Yes",
          //   style: TextStyle(
          //   fontWeight: FontWeight.bold,
          //   fontSize: 16,
          //   color: Colors.red
          // ),
          ),
        ),
      ],
    );
  }

  static void hideProgress(BuildContext? context){
    if(context ==null)return;




    Navigator.of(context).pop();
  }




  static bool validateEmail(String value){
     bool emailValid =
    RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(value);
     return emailValid;
  }


  static void showSnackBar(String title,String message){
    Get.snackbar(title,message ,
        titleText: Text(title,style: TextStyle(
            fontSize: 20,
            color: Colors.red
        ),),
        messageText: Text(message,style: TextStyle(
            fontSize: 16,
            color: Colors.white
        ),),
        backgroundColor: CommonColors.yellowColor.withOpacity(0.4),

    );
  }

  static void logout(){
    AppPreferences().removeAllPreferences();
    AppPreferences().setBool('isAuth', false);
    Get.to(LoginScreen(),popGesture: false);
  }

  static void showCustomSnackBar(String title,String message,{Duration? duration,SnackPosition? position}){
    Get.snackbar(title,message ,
        titleText: Text(title,style: TextStyle(
          fontSize: 20,
          color: Colors.red
        ),),
        messageText: Text(message,style: TextStyle(
          fontSize: 16,
          color: Colors.white
        ),),
        backgroundColor: CommonColors.yellowColor.withOpacity(0.4),
        duration: duration,
        snackPosition: position
    );
  }
}
import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:m_a_q/screen/incentive_screen.dart';
import 'package:m_a_q/screen/login_screen.dart';
import 'package:m_a_q/screen/profile_screen.dart';
import 'package:m_a_q/utils/common_colors.dart';
import 'package:m_a_q/utils/utility.dart';

import '../screen/product_information.dart';
import '../screen/team_screen.dart';
import '../screen/withdraw_history_page.dart';
import 'app_preferences.dart';
class Common {
  static String bearerToken = "";
  static String emailId = "";
  //static String bearerToken = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1bmlxdWVfbmFtZSI6InVzZXJAZXhhbXBsZS5jb20iLCJuYmYiOjE2OTUzNzY0NDYsImV4cCI6MTY5NTk4MTI0NiwiaWF0IjoxNjk1Mzc2NDQ2fQ.FRkv6F5pMv42FQBb-iFlanr69ypGS0upjv4pj8cJgJU";
  static String serviceUnavailable = "";




  static Widget headerRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Expanded(
        //     child: Container(
        //   color: CommonColor.violet,
        //   padding: const EdgeInsets.symmetric(vertical: 1),
        // )),
        // const Padding(
        //     padding: EdgeInsets.symmetric(horizontal: 0.5, vertical: 0.5)),
        Image.asset(
          "assets/image/trendorent_logo.png",
          height: 120,
        ),
        // Text(
        //   "TREND ON RENT",
        //   textAlign: TextAlign.center,
        //   style: CommonTextStyles.titleTextStyle,
        //   // TextStyle(
        //   //     fontSize: 30, fontWeight: FontWeight.w600),
        // ),
        // const Padding(
        //     padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10)),
        // Expanded(
        //     child: Container(
        //   color: CommonColor.violet,
        //   padding: const EdgeInsets.symmetric(vertical: 1),
        // )),
      ],
    );
  }


  logoutUserr() {

   showLogoutConfirmationDialog();
  }

  static Widget errorData(){
    return  Center(child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.error_outline_sharp,color: Colors.red,size: 50,),
        SizedBox(height: 16,),
        Text("Somthing Went Wrong !",style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,fontSize: 16
        ),),
      ],
    ),);
  }

  static Widget bottomNav(int activeIndex){
    return ConvexAppBar(
      backgroundColor: Colors.grey.shade900,
      initialActiveIndex: activeIndex,
      activeColor: CommonColors.yellowColor,
      color: CommonColors.yellowColor,
      style: TabStyle.react,
      onTap: (index){
        switch (index) {
          case 0:
            Get.off(() =>WithdrawHistoryPage(), transition: Transition.noTransition);
            break;
          case 1:
            Get.off(() =>IncentiveScreen(), transition: Transition.noTransition);
            break;
          case 2:
            Get.off(() =>DashboardScreen(), transition: Transition.noTransition);
            break;
          case 3:
            Get.off(() =>ProfileScreen(), transition: Transition.noTransition);
            break;
          case 4:
           Utility.showLogoutConfirmationDialog();
            //Get.to(ProductInformationScreen(), transition: Transition.noTransition);
            break;


        }
      },
      items:  <TabItem>[
        TabItem(
          icon: Image.asset("assets/new_images/img.png",width: 12,),
          title: 'Withdraw',
        ),
        TabItem(
          icon: Image.asset("assets/new_images/img_1.png",width: 12,color: Colors.white,),
          title: 'Incentive',
        ),
        TabItem(
          icon: Icon(Icons.dashboard,color: Colors.white,),
          title: 'Dashboard',
        ),
        const TabItem(
          icon: Icon(Icons.person,color: Colors.white,),
          title: 'Profile',
        ),
        TabItem(
          icon: Icon(Icons.logout,color: Colors.white,),
          title: 'Logout',
        ),
        // TabItem(
        //   icon: Image.asset("assets/images/commission.png",width: 12,),
        //   title: 'Commission',
        // ),


      ],
    );
  }

  void showLogoutConfirmationDialog() {
    Get.defaultDialog(
      barrierDismissible: false,
      title: "Logout",
      content: Text("Your Session has been expired please sign in again"),
      actions: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor:
                CommonColors.yellowColor, // Set the desired background color
          ),
          onPressed: () {
            AppPreferences().removeAllPreferences();
            AppPreferences().setBool('isAuth',false);
            Common.bearerToken = "";
            Get.offAll(() =>const LoginScreen());

           // Get.offAllNamed(NameRoutes.loginScreen);
          }, // Cancel button
          child: Text("OK"),
        ),
      ],
    );
  }


}


class DynamicTwoLineText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final int maxLines;

  DynamicTwoLineText({
    required this.text,
    this.style = const TextStyle(),
    this.maxLines = 2,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Text(
          text,
          style: style,
          maxLines: maxLines,
          overflow: TextOverflow.clip, // Change this to TextOverflow.clip if you want to clip the text.
        );
      },
    );
  }
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/api/rest_client.dart';
import 'package:m_a_q/dialogues/contact_us_dialogue.dart';
import 'package:m_a_q/screen/activation_screen.dart';
import 'package:m_a_q/screen/commission_history.dart';
import 'package:m_a_q/screen/incentive_screen.dart';
import 'package:m_a_q/screen/product_information.dart';
import 'package:m_a_q/screen/referral_page.dart';
import 'package:m_a_q/screen/team_screen.dart';
import 'package:m_a_q/screen/withdraw_history_page.dart';
import 'package:m_a_q/utils/common.dart';

import '../utils/utility.dart';


class DashboardController extends GetxController {

  RxBool isLoading = true.obs;
  RxBool isError = false.obs;

  RestClient restClient = RestClient();
  RxStatus status = RxStatus.loading();
  TextEditingController controllerr =TextEditingController();
  RxInt activeIndex = 0.obs;
  bool isActive = false;
  var data;

  //------------------------------
  //contact us Page
  //------------------------------
  TextEditingController subjectController =TextEditingController();
  TextEditingController messageController =TextEditingController();



  @override
  void onInit() {
    isLoading.value = true;

    super.onInit();
    getDashboardData();
  }

  @override
  void dispose(){
    subjectController.dispose();
    messageController.dispose();
    super.dispose();

  }

  void switchButton(int i){
    activeIndex.value = i;
  }


  getDashboardData() async {
    isError.value = false;
    isLoading.value=true;
    try {


      var response = await restClient.get(path: 'api/User/dashboardData');
      print(response.data);

      if (response.statusCode == 200) {
        isError.value = false;
        isLoading.value=false;
        Map<String, dynamic> mData = response.data;
        data = mData['data']['getResult'];
        isActive =data["isActive"] ;
        Common.emailId = data["email"] ?? "";
        controllerr.text ="https://marketalphaquest.com/maq/register/${data["userName"]}";

      }

    } catch (error) {
      isLoading.value=false;
      isError.value = true;
      if(Utility.CurrentStatusCode == 401){

        Utility.showSnackBar("Invalid Credentials.", "Internal Error");
        return;
      }

      Utility.showSnackBar("Error !", error.toString());
    }
  }

  void switchPage(int index) {
    switch (index) {
      case 0:
        Get.to(WithdrawHistoryPage(), transition: Transition.noTransition);
        break;
      case 1:
        Get.to(DashboardScreen(), transition: Transition.noTransition);
        break;
      case 2:
        Get.to(CommissionHistory(), transition: Transition.noTransition);
        break;
      case 3:
        Get.to(ReferralPage(), transition: Transition.noTransition);
        break;
      case 4:
        Get.to(ProductInformationScreen(), transition: Transition.noTransition);
        break;

      case 5:
        Get.to(ActivationPage(), transition: Transition.noTransition);
        break;
    }
  }

  void transitePage(int index) {
    switch (index) {
      case 0:
        Get.to(() =>WithdrawHistoryPage(), transition: Transition.noTransition);
        break;
      case 1:
        Get.to(() =>DashboardScreen());
        break;
      case 2:
        Get.to(() =>IncentiveScreen(), transition: Transition.noTransition);
        break;
      case 3:
        Get.to(() =>ReferralPage());
        break;
      case 4:
        Get.to(() => const ProductInformationScreen());
        break;

      case 5:
        Get.to(() => const ActivationPage());
        break;
    }
  }

  void openContactUsDialogue(){
    Get.dialog(Dialog(

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0.0,
      insetPadding: EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: Colors.transparent,
      child: const ContactUsDialog(),
    ),
        barrierColor: Colors.black.withOpacity(.9)
    );
  }
  void contactUs (BuildContext context) async {

    Utility.showProgress(context, "message");


    try {
      Map<String, dynamic> mData = {
        "subject": subjectController.text.trim().toLowerCase(),
        "message": messageController.text.trim().toLowerCase()
      };


      var response = await restClient.post(path: 'api/User/contactUs', data: mData);
      Utility.hideProgress(context);

      if (response.statusCode == 200) {
        Get.back();
        showSuccessDialog("Request sent successfully ");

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
                      style:const TextStyle(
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
                    // Get.back();
                    Get.back();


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
}
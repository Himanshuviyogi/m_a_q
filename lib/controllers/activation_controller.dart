import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:m_a_q/modals/activation_model.dart';

import '../api/rest_client.dart';
import '../modals/commission_model.dart';
import '../screen/activation_screen.dart';
import '../screen/commission_history.dart';
import '../screen/product_information.dart';
import '../screen/referral_page.dart';
import '../screen/team_screen.dart';
import '../screen/withdraw_history_page.dart';
import '../utils/utility.dart';
class ActivationController extends GetxController{
  RxBool isLoading = true.obs;
  List<ActivationModel> activationListList = [];
  TextEditingController controllerr = TextEditingController();

  RestClient restClient = RestClient();
  RxStatus status = RxStatus.loading();
  var data;
  RxBool isError = false.obs;
  RxInt activeIndex = 0.obs;
  String? walletAddress,balance;
  bool isWalletAvailable = false;
  bool isEnableActivationAmount = false;
  var selectedAmount = RxString('\$20');
  @override
  void onInit() {
    isLoading.value = true;
    getActivationData();
    super.onInit();
  }

  regenerateWallet()async{

  }


  void setSelectedGenders(String value) {
    selectedAmount.value = value;
    // print("selectedGenders.value  : ${selectedGenders.value}");
  }

  activate()async{
    Utility.showProgress(Get.context!,"");
    int amount = selectedAmount == "\$20"? 20 :100;
    try {

      Map<String, dynamic> mData = {
        "walletAddress": "0x4C808ccdf3FB450EaCef745CDBE99Df91B0e1Abe",
        "amount" : 20

      };

      var response = await restClient.get(path: 'api/User/activateOrRenewAccount?amount=$amount', data: mData);


      Utility.hideProgress(Get.context!);
      print(Utility.CurrentStatusCode.toString());

      if (response.statusCode == 200) {
        Map<String, dynamic> mData = response.data;
        String message = mData['message'];
        Utility.showSnackBar("Successful", message);


      }





    } catch (error) {
      print(error);
      //isLoggingIn.value = false;
      Utility.hideProgress(Get.context!);
      if(Utility.CurrentStatusCode == 401){

        Utility.showSnackBar("Login failed !", error.toString());
        return;
      }

      Utility.showSnackBar("Unsuccessful", error.toString());
    }
  }
  getActivationData() async {
    isError.value = false;
    isLoading.value=true;
    try {


      var response = await restClient.get(path: 'api/User/getWalletAddress?pageNumber=1&pageSize=10');
      print(response.data);

      if (response.statusCode == 200) {

        Map<String, dynamic> mData = response.data;
       data = mData['data']['list'];
       List<dynamic> activationData =mData['data']['list'];

        activationListList =  activationData.map((e) => ActivationModel.fromJson(e)).toList();
        walletAddress =mData["walletAddress"] ?? "--";
        isEnableActivationAmount =mData["isEnableActivationAmount"] ??false;
        balance =mData["totalBalanceAmount"].toStringAsFixed(2);
        if(walletAddress==null|| walletAddress!.isEmpty){
          isWalletAvailable = false;
        }else{
          isWalletAvailable = true;
          controllerr.text = walletAddress!;
        }
        isError.value = false;
        isLoading.value=false;
      }

    } catch (error) {
      isLoading.value=false;
      isError.value = true;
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
        Get.to(WithdrawHistoryPage());
        break;
      case 1:
        Get.to(DashboardScreen());
        break;
      case 2:
        Get.to(CommissionHistory());
        break;
      case 3:
        Get.to(ReferralPage());
        break;
      case 4:
        Get.to(ProductInformationScreen());
        break;

      case 5:
        Get.to(ActivationPage());
        break;
    }
}
}
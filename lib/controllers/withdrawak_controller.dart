import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/dialogues/transaction_password_alert.dart';
import 'package:m_a_q/dialogues/wallet_address_dialog.dart';
import 'package:m_a_q/dialogues/withdraw_amount_dialog.dart';
import 'package:m_a_q/modals/withdraw_history.dart';

import '../api/rest_client.dart';
import '../screen/activation_screen.dart';
import '../screen/commission_history.dart';
import '../screen/product_information.dart';
import '../screen/referral_page.dart';
import '../screen/team_screen.dart';
import '../screen/withdraw_history_page.dart';
import '../utils/utility.dart';
class WithdrawalController extends GetxController{
  RxBool isLoading = true.obs;
  RxBool isError = false.obs;
  List<WithdrawalHistoryModel> withdrawHistory = [];

  RestClient restClient = RestClient();
  RxStatus status = RxStatus.loading();
  var data;
  Map<String, dynamic> mData = Map();
  String walletAddress = "";

  final dialogPasswordController = TextEditingController();
  final dialogWalletAddressController = TextEditingController();
  final dialogWithdrawPassword = TextEditingController();

  RxBool obsecureDialoguetext = true.obs;

  RxBool isChangingPassword = false.obs;
  @override
  void onInit() {
    isLoading.value = true;



    getWithdrawHistory();
    print('object');
    super.onInit();
  }




  getWithdrawHistory() async {
    try {

      isLoading.value=true;

      var response = await restClient.get(path: 'api/User/withdrawHistoryList?pageNumber=1&pageSize=10');
      print(response.data);

      if (response.statusCode == 200) {

        mData = response.data;
        walletAddress =  mData["withdrawableWalletAddress"]??"--";
        data = mData['data']['result'];
        List<dynamic> history =mData['data']['result'];

        withdrawHistory =  history.map((e) => WithdrawalHistoryModel.fromJson(e)).toList();
        isLoading.value=false;
        isError.value = false;
      }

    } catch (error) {
      isError.value = true;
      isLoading.value=false;

      if(Utility.CurrentStatusCode == 401){

        Utility.showSnackBar("Invalid Credentials.", "Internal Error");
        return;
      }

      Utility.showSnackBar("Login error", error.toString());
    }
  }

  void withDraw() {

    if(mData["isTransactionPasswordSet"] == false){

      showTransactionPasswordNotSetDialog();

      return;

    }
    if(mData["isWalletAddressSet"] == false){
      showWalletAddressEmptyDialog();
      return;


    }

    dialogWithdrawPassword.clear();


    Get.dialog(Dialog(

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0.0,
      insetPadding: EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: Colors.transparent,
      child: const WithDrawAmountDialogue(),
    ),
        barrierColor: Colors.black.withOpacity(.9)
    );









  }


  void withDrawAmount (BuildContext context) async{
    Utility.showProgress(context, "message");


    try {
      Map<String, dynamic> inputValue = {
        "walletAddress": mData["withdrawableWalletAddress"],
        "transactionPassword": dialogWithdrawPassword.text.trim()
      };


      var response = await restClient.post(path: 'api/User/withdrawAmount', data: inputValue);
      Utility.hideProgress(context);

      if (response.statusCode == 200) {
        Get.back();
        showSuccessDialog("Withdraw Successful.");

        //
      }

    } catch (error) {
      Utility.hideProgress(Get.context);

      Utility.showSnackBar("Unsuccessful !", error.toString());
    }
  }


  void setData() async {

    if(mData["isTransactionPasswordSet"] == false){

      showTransactionPasswordNotSetDialog();
      return;

    }
    if(mData["isWalletAddressSet"] == false){
      showSetWalletAddressDialog();

    }

  }

  showTransactionPasswordNotSetDialog(){
    Get.dialog(Dialog(

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0.0,
      insetPadding: EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: Colors.transparent,
      child: const TransactionPasswordAlert(),
    ),
        barrierColor: Colors.black.withOpacity(.9)
    );
  }

   showSetWalletAddressDialog(){
    Get.dialog(Dialog(

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0.0,
      insetPadding: EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: Colors.transparent,
      child: const SetWalletAddressDialogue(),
    ),
      barrierColor: Colors.black.withOpacity(.9)
    );
  }

   showWalletAddressEmptyDialog(){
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
             const Align(

                 alignment: Alignment.center,
                 child: Padding(
                   padding: EdgeInsets.all(10.0),
                   child: Text(
                       "Wallet Address is not set !",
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

  void setWalletAddress(BuildContext context) async {


    Utility.showProgress(context, "message");


    try {
      Map<String, dynamic> mData = {
        "walletAddress": dialogWalletAddressController.text.trim(),
        "transactionPassword": dialogPasswordController.text.trim()
      };


      var response = await restClient.post(path: 'api/User/setWalletAddress', data: mData);
      Utility.hideProgress(context);

      if (response.statusCode == 200) {
        Get.back();
        showSuccessDialog("Wallet Address save successful ");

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
                    // Get.back();
                    Get.back();
                    getWithdrawHistory();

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

  printData() {
    print("dadgfgfggggfgf");
  }
}
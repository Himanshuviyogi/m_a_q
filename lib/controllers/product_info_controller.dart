

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/modals/product_info_model.dart';
import 'package:m_a_q/modals/withdraw_history.dart';

import '../api/rest_client.dart';
import '../screen/activation_screen.dart';
import '../screen/commission_history.dart';
import '../screen/product_information.dart';
import '../screen/referral_page.dart';
import '../screen/team_screen.dart';
import '../screen/withdraw_history_page.dart';
import '../utils/common_colors.dart';
import '../utils/utility.dart';
class ProductInfoController extends GetxController{
  RxBool isLoading = true.obs;
  List<ProductInfoModel> productInfo = [];
  RxBool isError = false.obs;

  RestClient restClient = RestClient();
  RxStatus status = RxStatus.loading();
  var data;
  @override
  void onInit() {
    isLoading.value = true;



    getWithdrawHistory();
    print('object');
    super.onInit();
  }


  getWithdrawHistory() async {
    try {


      var response = await restClient.get(path: 'api/User/productsList?pageNumber=1&pageSize=10');
      print(response.data);

      if (response.statusCode == 200) {


        Map<String, dynamic> mData = response.data;
        data = mData['data']['result'];
        List<dynamic> history =mData['data']['result'];

        productInfo =  history.map((e) => ProductInfoModel.fromJson(e)).toList();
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

  void showDescrption(BuildContext context,int index) {
    Get.dialog(Dialog(

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 0.0,
      insetPadding: EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: Colors.transparent,
      child:  descriptionDialogue(context,index),
    ),
        barrierColor: Colors.black.withOpacity(.9)
    );
  }


  Widget descriptionDialogue(BuildContext context,int index){
    return Container(
      constraints: BoxConstraints(
        // minHeight: 200, //minimum height
        // minWidth: 140, // minimum width




        maxHeight: MediaQuery.of(context).size.height-250,
        //maximum height set to 100% of vertical height

        maxWidth: MediaQuery.of(context).size.width-80,
        //maximum width set to 100% of width
      ),
      padding: EdgeInsets.only(bottom: 10),



      child: Stack(
        children: <Widget>[
          Container(
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.only(
              top: 18.0,
              bottom: 20,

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
            child:  SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  SizedBox(
                    height: 15.0,
                  ),
                  Align(

                      alignment: Alignment.center,
                      child: Padding(
                        padding: EdgeInsets.all(10.0),
                        child: Text(
                            "Description",
                            style:TextStyle(
                                fontSize: 22.0,
                                color: Colors.white,
                                fontWeight: FontWeight.bold

                            )),
                      )//
                  ),
                  SizedBox(height: 10,),



                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0),
                    child:Text(
                     "${productInfo[index].description}",
                      style: TextStyle(
                        color: Colors.white,

                      ),
                      textAlign: TextAlign.center,

                    ),
                  ),


                ],
              ),
            ),
          ),
          Positioned(
            right: 20,
            top: 20,
            child: GestureDetector(
              onTap: (){
                Get.back();
                //Navigator.of(context).pop();
              },
              child:  Align(
                alignment: Alignment.topRight,


                child: Icon(Icons.close, color: CommonColors.green),

              ),
            ),
          ),
        ],
      ),
    );
  }
}
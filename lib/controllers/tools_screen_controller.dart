import 'package:get/get.dart';
import 'package:m_a_q/modals/product_info_model.dart';
import 'package:m_a_q/modals/tools_info_model.dart';
import 'package:m_a_q/modals/withdraw_history.dart';

import '../api/rest_client.dart';
import '../screen/activation_screen.dart';
import '../screen/commission_history.dart';
import '../screen/product_information.dart';
import '../screen/referral_page.dart';
import '../screen/team_screen.dart';
import '../screen/withdraw_history_page.dart';
import '../utils/utility.dart';
class ToolsInfoController extends GetxController{
  RxBool isLoading = true.obs;
  List<ToolsInfoModel> productInfoo = [];
  RxBool isError = false.obs;

  RestClient restClient = RestClient();
  RxStatus status = RxStatus.loading();
  var data;
  @override
  void onInit() {
    isLoading.value = true;
    getToolsInfo();
    super.onInit();
  }


  getToolsInfo() async {
    try {


      var response = await restClient.get(path: 'api/user/toollist?pageNumber=1&pageSize=10');
      print(response.data);

      if (response.statusCode == 200) {


        Map<String, dynamic> mData = response.data;
        data = mData['data']['result'];
        List<dynamic> history =mData['data']['result'];

        productInfoo =  history.map((e) => ToolsInfoModel.fromJson(e)).toList();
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
}
import 'package:get/get.dart';
import 'package:m_a_q/modals/commission_model.dart';
import 'package:m_a_q/modals/referral_model.dart';

import '../api/rest_client.dart';
import '../screen/activation_screen.dart';
import '../screen/commission_history.dart';
import '../screen/product_information.dart';
import '../screen/referral_page.dart';
import '../screen/team_screen.dart';
import '../screen/withdraw_history_page.dart';
import '../utils/utility.dart';
class ReferaalController extends GetxController{

  RxBool isLoading = true.obs;
  RxBool isError = false.obs;
  List<ReferralModel> referralList = [];

  RestClient restClient = RestClient();
  RxStatus status = RxStatus.loading();
  var data;
  int activeCount=0;
  int totalCount=0;

  RxBool isListLoading = true.obs;
  @override
  void onInit() {
    isLoading.value = true;



    getTotalActiveCount();

    super.onInit();
  }

  getTotalActiveCount() async {
    try {


      var response = await restClient.get(path: 'api/User/teamActiveCount');
      print(response.data);

      if (response.statusCode == 200) {

        Map<String, dynamic> mData = response.data["data"]["getResult"];
        activeCount=mData["activeCount"] ?? 0;
        totalCount=mData["totalCount"] ?? 0;
        isLoading.value=false;
        isError.value =false;
        getReferralHistory();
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


  getReferralHistory() async {
    try {

      isListLoading.value = true;

      var response = await restClient.get(path: 'api/User/referralTeamList?pageNumber=1&pageSize=10');
      print(response.data);

      if (response.statusCode == 200) {

        Map<String, dynamic> mData = response.data;
        // activeCount=mData["totalActive"]==null ? 0 : mData["totalActive"];
        // totalCount=mData["totalDeactive"]==null? 0 :mData["totalDeactive"];
        data = mData['data']['result'];
        List<dynamic> commissions =mData['data']['result'];

        referralList =  commissions.map((e) => ReferralModel.fromJson(e)).toList();

        isListLoading.value=false;
        isError.value =false;
      }

    } catch (error) {
      isError.value = true;
      isListLoading.value=false;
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
    }
}
}
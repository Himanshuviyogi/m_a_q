import 'package:get/get.dart';
import 'package:intl/date_time_patterns.dart';
import 'package:intl/intl.dart';
import 'package:m_a_q/modals/wallet_history.dart';
import 'package:m_a_q/modals/withdraw_history.dart';

import '../api/rest_client.dart';
import '../screen/activation_screen.dart';
import '../screen/commission_history.dart';
import '../screen/product_information.dart';
import '../screen/referral_page.dart';
import '../screen/team_screen.dart';
import '../screen/withdraw_history_page.dart';
import '../utils/utility.dart';
class WalletHistoryController extends GetxController{
  RxBool isLoading = true.obs;
  RxBool isError = false.obs;
  List<WalletHistoryModel> walletHistory = [];

  RestClient restClient = RestClient();
  RxStatus status = RxStatus.loading();
  var data;
  Map<String, dynamic>? mData;
  @override
  void onInit() {
    isLoading.value = true;



    getWithdrawHistory();
    print('object');
    super.onInit();
  }

  String getTransnactionDate(int number){
    String? date =  walletHistory[number].dateTime;
    if(date==null){
      return "--/--/--";
    }
    var mdyString = '04/23/99';
    var dateTime2 = DateFormat('dd/MM/yy').parse(date);
    final DateFormat formatter = DateFormat('dd-MM-yyyy');
    final String formatted = formatter.format(dateTime2);


    return formatted;

  }


  getWithdrawHistory() async {
    try {


      var response = await restClient.get(path: 'api/User/getWalletHistoryList?pageNumber=1&pageSize=10');
      print(response.data);

      if (response.statusCode == 200) {

        mData = response.data;
        data = mData!['data']['result'];
        List<dynamic> history =mData!['data']['result'];

        walletHistory =  history.map((e) => WalletHistoryModel.fromJson(e)).toList();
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
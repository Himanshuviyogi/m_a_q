import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/incentive_controller.dart';
import 'package:m_a_q/controllers/product_info_controller.dart';
import 'package:url_launcher/url_launcher.dart';

import '../utils/common.dart';
import '../utils/common_colors.dart';
import '../utils/utility.dart';
class IncentiveScreen extends StatefulWidget {
  const IncentiveScreen({Key? key}) : super(key: key);

  @override
  State<IncentiveScreen> createState() => _IncentiveScreenState();
}

class _IncentiveScreenState extends State<IncentiveScreen> {
  IncentiveController controller = Get.put(IncentiveController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.black,
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Colors.grey[850],
        automaticallyImplyLeading: false,
        title: Text(
          "Incentive",
          style: TextStyle(
              color: Colors.yellowAccent.shade700,
              fontWeight: FontWeight.bold,
              fontSize: 22),
        ),
        // leading: Padding(
        //   padding: EdgeInsets.only(left: 10),
        //   child: IconButton(
        //     onPressed: () {
        //       Get.back();
        //     },
        //     icon: const Icon(Icons.arrow_back_ios),
        //   ),
        // ),
        leadingWidth: 28,
        actions: <Widget>[
          IconButton(
            icon: const Icon(
              Icons.notifications,
              color: Colors.white,
            ),
            onPressed: () {
              // do something
            },
          ),
          // IconButton(
          //   icon: const Icon(
          //     Icons.menu,
          //     color: Colors.white,
          //   ),
          //   onPressed: () {
          //     // do something
          //   },
          // ),
        ],
      ),
      bottomNavigationBar: Common.bottomNav(1),
      body: Obx(() =>controller.isError.isTrue ? Common.errorData(): controller.isLoading.isTrue?
      const Center(child: CircularProgressIndicator()) :
      SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(
            
            children: [
              SizedBox(height: 10,),

              incentiveData("Total Incentive","assets/images/img_2.png", controller.data["totalIncentive"]),
              incentiveData("Total Direct Income","assets/images/img_2.png", controller.data["totalDirectIncome"]),
              incentiveData("Total Indirect Income","assets/images/img_2.png", controller.data["totalIndirectIncome"]),
              incentiveData("Total Peer Income","assets/images/img_2.png", controller.data["peerIncome"]),
              // Visibility(
              //   visible: false,
              //     child: incentiveData("Direct Referral Incentive","assets/images/img_1.png", 20)),
              //incentiveData("Direct Referral Incentive","assets/images/img.png", controller.data["totalGroupDevelopmentIncentive"]),
              // Container(
              //   height: 100,
              //
              //   child: ListView.builder(
              //     itemCount: controller.incentiveList.length,
              //     itemBuilder: (context, index) {
              //       return rankData(controller.incentiveList[index].ranking!, controller.incentiveList[index].amount!);
              //     },
              //
              //
              //   ),
              //
              // ),
              // Container(
              //   padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
              //   decoration: BoxDecoration(
              //       color: CommonColors.greyColor,
              //       borderRadius: BorderRadius.circular(10)
              //   ),
              //
              //   child: Column(
              //     children: [
              //       SizedBox(height: 20,),
              //       Row(
              //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //         children: [
              //           Text("Sr.No",style: yellowText(16),),
              //           Text("Name Of Business",style: yellowText(16),),
              //           Text("Sr.No",style: TextStyle(
              //             color: Colors.transparent,
              //             fontSize: 16,
              //
              //           ),),
              //         ],
              //       ),
              //       Divider(color: Colors.yellow[800],thickness: 3,),
              //
              //       SizedBox(height: 15,),
              //
              //
              //       Container(
              //         height: 500,
              //         child: ListView.separated(
              //           itemCount: controller.productInfo.length,
              //           itemBuilder: (context, index) {
              //             return productInformationCell(index);
              //           },
              //           separatorBuilder: (context, index) {
              //             return Divider(thickness: 1,color: Colors.yellow.withOpacity(0.6),);
              //           },
              //         ),
              //       ),
              //
              //
              //     ],
              //   ),
              // )
          
            ],
          ),
        ),
      )),
    );
  }
  
  Widget incentiveData(String name,String image ,int value){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Container(

        height: 100,

        padding: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
            color: CommonColors.greyColor,
            borderRadius: BorderRadius.circular(8)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: yellowText(16),
                ),
                SizedBox(height: 8,),
                Text(
                  "\$ $value",
                  style: whiteText(32),
                ),

              ],
            ),
            Image.asset(image,height: 60,)
          ],
        ),
      ),
    );
  }

  Widget rankData(String name ,int value){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4,horizontal: 5),
      child: Container(

        height: 90,
        width: 160,

        padding: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
            color: CommonColors.greyColor,
            borderRadius: BorderRadius.circular(8)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              name,
              style: yellowText(16),
            ),
            SizedBox(height: 8,),
            Text(
              value.toString() + " USDT",
              style: whiteText(20),
            ),

          ],
        ),
      ),
    );
  }


  TextStyle whiteText(double size) {
    return TextStyle(
        color: Colors.white,
        fontSize: size,
        fontWeight: FontWeight.bold);
  }

  TextStyle yellowText(double size) {
    return TextStyle(
        color: Colors.yellow[800],
        fontSize: size,
        fontWeight: FontWeight.bold);
  }
  
  Widget searchBox(){
    return Container(
      width: MediaQuery.of(context).size.width* 0.6,
      padding: EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.white.withOpacity(0.6),
          width: 2.0,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                border: InputBorder.none,
                hintStyle: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 16,
                    fontWeight: FontWeight.bold)
                ),
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold)
              ),

              ),



          IconButton(
            icon: Icon(Icons.search,color: Colors.white,),
            onPressed: () {
              // Implement your search functionality here
            },
          ),
        ],
      ),
    );
  }

  openlink(String link) async {
    try{
      var uri = Uri.parse(link);
      if (await canLaunchUrl(uri)){
        await launchUrl(uri);
      } else {
        Utility.showSnackBar("Url error", "Can't open url");
    }

    }catch(error){

      print(error);
      Utility.showSnackBar("Url error", error.toString());
    }
  }

}

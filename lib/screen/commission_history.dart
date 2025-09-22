import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/commission_controller.dart';
import '../utils/common.dart';
import '../utils/common_colors.dart';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';
class CommissionHistory extends StatefulWidget {
  const CommissionHistory({Key? key}) : super(key: key);

  @override
  State<CommissionHistory> createState() => _CommissionHistoryState();
}

class _CommissionHistoryState extends State<CommissionHistory> {
  CommissionController controller = Get.put(CommissionController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.grey[850],
        title: Text(
          "Commission History",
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
              controller.getCommissionHistory();
            },
          ),
          IconButton(
            icon: const Icon(
              Icons.menu,
              color: Colors.white,
            ),
            onPressed: () {
              // do something
            },
          ),
        ],
      ),
      bottomNavigationBar: ConvexAppBar(
        backgroundColor: Colors.grey.shade900,
        initialActiveIndex: 2,
        activeColor: CommonColors.yellowColor,
        color: CommonColors.yellowColor,
        style: TabStyle.react,
        onTap: (index){
          controller.switchPage(index);
        },
        items:  <TabItem>[
          TabItem(
            icon: Image.asset("assets/images/withdraw.png",width: 12,),
            title: 'Withdraw',
          ),
          TabItem(
            icon: Icon(Icons.dashboard,color: Colors.white,),
            title: 'Dashboard',
          ),
          TabItem(
            icon: Image.asset("assets/images/commission.png",width: 12,),
            title: 'Commission',
          ),


        ],
      ),
      body:Obx(() =>controller.isError.isTrue ? Common.errorData():
      controller.isLoading.value? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(

            children: [
              SizedBox(height: 20,),
              Container(
                height: 70,
                padding: EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                    color: CommonColors.greyColor,
                    borderRadius: BorderRadius.circular(2)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Sort ",
                          style: whiteText(16),
                        ),
                        Icon(
                          Icons.sort,
                          color: Colors.green,
                        )
                      ],
                    ),
                    searchBox()
                  ],
                ),
              ),
              SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                decoration: BoxDecoration(
                    color: CommonColors.greyColor,
                    borderRadius: BorderRadius.circular(10)
                ),

                child: Column(
                  children: [
                    SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("User Id",style: yellowText(13),),
                        Text("Name",style: yellowText(13),),
                        Text("Date",style: yellowText(13),),
                        Text("Commission",style: yellowText(13),),

                      ],
                    ),
                    Divider(color: Colors.yellow[800],thickness: 2,),

                    SizedBox(height: 6,),
                    Container(
                      height: 230,
                      child: ListView.separated(
                        itemCount: controller.commissionList.length,
                        itemBuilder: (context, index) {
                          return commissionHisCell(index);
                        },
                        separatorBuilder: (context, index) {
                          return Divider(thickness: 2,color: Colors.white.withOpacity(0.6),);
                        },
                      ),
                    ),


                  ],
                ),
              )

            ],
          ),
        ),
      )),
    );
  }

  Widget commissionHisCell(int index){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("${controller.commissionList[index].userId}",style: whiteText(13),),
          Text(controller.commissionList[index].name ?? "Unknown ",style: whiteText(13),),
          Text("${controller.commissionList[index].dateTime}",style: whiteText(13),),
          Text("${controller.commissionList[index].commissionPer}",style: whiteText(13),),
         ]
    ));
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
}

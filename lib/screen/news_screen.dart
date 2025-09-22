import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/news_screen_controller.dart';
import 'package:m_a_q/controllers/product_info_controller.dart';
import 'package:url_launcher/url_launcher.dart';

import '../utils/common.dart';
import '../utils/common_colors.dart';
import '../utils/utility.dart';
class NewsScreen extends StatefulWidget {
  const NewsScreen({Key? key}) : super(key: key);

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  NewsInfoController controller = Get.put(NewsInfoController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.grey[850],
        title: Text(
          "News",
          style: TextStyle(
              color: Colors.yellowAccent.shade700,
              fontWeight: FontWeight.bold,
              fontSize: 22),
        ),
        leading: Padding(
          padding: EdgeInsets.only(left: 10),
          child: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: const Icon(Icons.arrow_back_ios),
          ),
        ),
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
      // bottomNavigationBar: BottomNavigationBar(
      //   backgroundColor: Colors.black,
      //   selectedItemColor: CommonColors.yellowColor,
      //   unselectedItemColor: CommonColors.yellowColor,
      //   type: BottomNavigationBarType.fixed,
      //   items: const <BottomNavigationBarItem>[
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.home_sharp),
      //       label: 'Home',
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.dashboard),
      //       label: 'Dashboard',
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.person),
      //       label: 'Profile',
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.logout),
      //       label: 'Logout',
      //     ),
      //
      //   ],
      // ),
      body: Obx(() =>controller.isError.isTrue ? Common.errorData(): controller.isLoading.value?
      const Center(child: CircularProgressIndicator()) :
      SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Expanded(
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
                  Expanded(
                    child: Container(
                      //height: MediaQuery.of(context).size.height-300,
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
                              Text("Sr.No",style: yellowText(16),),
                              Text("Name Of Business",style: yellowText(16),),
                              const Text("Sr.No",style: TextStyle(
                                color: Colors.transparent,
                                fontSize: 16,

                              ),),
                            ],
                          ),
                          Divider(color: Colors.yellow[800],thickness: 3,),

                          SizedBox(height: 15,),


                          Expanded(

                            child: ListView.separated(
                              itemCount: controller.newsInfo.length,
                              itemBuilder: (context, index) {
                                return productInformationCell(index);
                              },
                              separatorBuilder: (context, index) {
                                return Divider(thickness: 1,color: Colors.yellow.withOpacity(0.6),);
                              },
                            ),
                          ),


                        ],
                      ),
                    ),
                  )

                ],
              ),
            ),
          ),
        ),
      )),
    );
  }

  Widget productInformationCell(int index){
    return Column(
        children: [
          SizedBox(height: 5,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("${index+1}",style: whiteText(16),),
                Text("${controller.newsInfo[index].nameOfNews}",style: whiteText(16),),
                Image.asset("assets/images/up_arrow.png",height: 18,color: Colors.transparent,),
              ],

            ),
          ),
          SizedBox(height: 5,),

          Container(

            height: 125,
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.black,
            ),
            width: MediaQuery.of(context).size.width,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Description",style: yellowText(20),),
                SizedBox(height: 10,),
                Text("${controller.newsInfo[index].description}",
                  maxLines: 3,
                  style: TextStyle(
                      fontSize: 16,

                      fontWeight: FontWeight.bold,
                      color: Colors.white.withOpacity(0.5)
                  ),),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: InkWell(
                    onTap: (){
                      openlink("${controller.newsInfo[index].urlLink}");
                    },
                    child: Text("Click here",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue
                      ),),
                  ),
                ),
              ],
            ),

          )
        ],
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

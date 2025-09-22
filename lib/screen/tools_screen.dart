import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/product_info_controller.dart';
import 'package:m_a_q/controllers/tools_screen_controller.dart';
import 'package:url_launcher/url_launcher.dart';

import '../utils/common.dart';
import '../utils/common_colors.dart';
import '../utils/utility.dart';
class ToolsScreen extends StatefulWidget {
  const ToolsScreen({Key? key}) : super(key: key);

  @override
  State<ToolsScreen> createState() => _ToolsScreenState();
}

class _ToolsScreenState extends State<ToolsScreen> {
  ToolsInfoController controller = Get.put(ToolsInfoController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.grey[850],
        title: Text(
          "Catalogs",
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
        centerTitle: false,
        actions: <Widget>[
          IconButton(
            icon: const Icon(
              Icons.notifications,
              color: Colors.white,
            ),
            onPressed: () {
              // do something
              controller.getToolsInfo();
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0,vertical: 10),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            color: CommonColors.greyColor,
            height:MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child:controller.productInfoo.isEmpty ?
            Center(child: Text("No Catalogs found..",style: yellowText(18),))
                :
            GridView.count(
              childAspectRatio: .6,
              // crossAxisCount is the number of columns
              crossAxisCount: 2,
              // This creates two columns with two items in each column
              children: List.generate(controller.productInfoo.length, (index) {
                return productGridCell(index);
              }),
            )
            // ListView.separated(
            //   //padding: EdgeInsets.only(bottom: 180),
            //   itemCount: controller.productInfoo.length,
            //   itemBuilder: (context, index) {
            //     return productCell(index);
            //   },
            //   separatorBuilder: (context, index) {
            //     return Divider(thickness: 1,color: Colors.yellow.withOpacity(0.6),);
            //   },
            // ),
          ),
        ),
      )),
    );
  }



  // Widget mainData(){
  //   return SafeArea(
  //     child: Padding(
  //       padding: const EdgeInsets.symmetric(horizontal: 10.0),
  //       child: Column(
  //
  //         children: [
  //
  //           // Container(
  //           //   height: 70,
  //           //   padding: EdgeInsets.symmetric(horizontal: 15),
  //           //   decoration: BoxDecoration(
  //           //     color: CommonColors.greyColor,
  //           //     borderRadius: BorderRadius.circular(2)
  //           //   ),
  //           //   child: Row(
  //           //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           //     children: [
  //           //       Row(
  //           //         children: [
  //           //           Text(
  //           //             "Sort ",
  //           //             style: whiteText(16),
  //           //           ),
  //           //           Icon(
  //           //             Icons.sort,
  //           //             color: Colors.green,
  //           //           )
  //           //         ],
  //           //       ),
  //           //       searchBox()
  //           //     ],
  //           //   ),
  //           // ),
  //           // SizedBox(height: 10,),
  //           Column(
  //             children: [
  //
  //
  //
  //               Container(
  //                 height:MediaQuery.of(context).size.height,
  //                 width: MediaQuery.of(context).size.width,
  //                 child:!controller.productInfoo.isEmpty ?
  //                 Center(child: Text("No Catalogs found..",style: yellowText(18),))
  //                     : ListView.separated(
  //                   padding: EdgeInsets.only(bottom: 180),
  //                   itemCount: controller.productInfoo.length,
  //                   itemBuilder: (context, index) {
  //                     return productCell(index);
  //                   },
  //                   separatorBuilder: (context, index) {
  //                     return Divider(thickness: 1,color: Colors.yellow.withOpacity(0.6),);
  //                   },
  //                 ),
  //               ),
  //
  //
  //             ],
  //           )
  //
  //         ],
  //       ),
  //     );
  //
  // }


  // {result: [{toolId: 29, nameOfTool: test,
  // description: kggkl,
  // urlLink: http://43.231.127.206/.net/Images/Tools/c413b956-a911-49ba-a26a-8d50a9bb6f90.docx,
  // thumbnail: http://43.231.127.206/.net/Images/Thumbnail/Catlog638320014777588832.jpg,
  // dateTime: 2023-10-04T05:31:31.523}


  Widget productGridCell(int index){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 500,
        padding: EdgeInsets.symmetric(horizontal: 20),
        width: MediaQuery.of(context).size.width/2,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.yellow.withOpacity(0.6),
                offset: const Offset(
                  1.0,
                  1.0,
                ),
                blurRadius: 2.0,
                spreadRadius: 1,
              ), //BoxShadow
              BoxShadow(
                color: Colors.black,
                offset: const Offset(0.0, 0.0),
                blurRadius: 0.0,
                spreadRadius: 0.0,
              ),
            ]
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20,),
                Align(
                  alignment: Alignment.center,
                  child: Container(
                    width: MediaQuery.of(context).size.width*.55/2,
                    // height: 300,
                    height: MediaQuery.of(context).size.width*.40/2,
                    color: CommonColors.greyColor.withOpacity(.4),
                    child: Image.network(
                      "${controller.productInfoo[index].thumbnail}",
                      fit: BoxFit.fill,
                      loadingBuilder: (BuildContext context, Widget child,
                          ImageChunkEvent? loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 10,),
                Text("${controller.productInfoo[index].nameOfTool}",style: yellowText(16),
                  maxLines: 2,
                ),
                const SizedBox(height: 10,),
                Container(
                  height: 90,
                  // decoration: BoxDecoration(
                  //   color: CommonColors.greyColor,
                  //     borderRadius: BorderRadius.circular(8),
                  //     // boxShadow: [
                  //     //   BoxShadow(
                  //     //     color: Colors.green.withOpacity(0.6),
                  //     //     offset: const Offset(
                  //     //       1.0,
                  //     //       1.0,
                  //     //     ),
                  //     //     blurRadius: 2.0,
                  //     //     spreadRadius: 1,
                  //     //   ), //BoxShadow
                  //     //   BoxShadow(
                  //     //     color: Colors.black,
                  //     //     offset: const Offset(0.0, 0.0),
                  //     //     blurRadius: 0.0,
                  //     //     spreadRadius: 0.0,
                  //     //   ),
                  //     // ]
                  // ),

                  child: Expanded(
                    flex: 1,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: ExpandableText("${controller.productInfoo[index].description}",
                        expandText: 'show more',
                        collapseText: 'show less',
                        maxLines: 3,
                        linkColor: Colors.blue,
                        style: TextStyle(
                            fontSize: 14,

                            fontWeight: FontWeight.bold,
                            color: Colors.white.withOpacity(0.5)
                        ), ),
                    ),
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: EdgeInsets.only(bottom: 10),

                child: InkWell(
                  onTap: (){
                    openlink("${controller.productInfoo[index].urlLink}");
                  },
                  child: Text("Click here",

                    style: TextStyle(
                      fontSize: 18,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.bold,
                      color: CommonColors.yellowColor,
                      decoration: TextDecoration.underline,
                    ),),
                ),
              ),
            ),



          ],


        ),

      ),
    );
  }
  Widget productCell(int index){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 320,
        padding: EdgeInsets.symmetric(horizontal: 20),
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.yellow.withOpacity(0.6),
                offset: const Offset(
                  1.0,
                  1.0,
                ),
                blurRadius: 2.0,
                spreadRadius: 1,
              ), //BoxShadow
              BoxShadow(
                color: Colors.black,
                offset: const Offset(0.0, 0.0),
                blurRadius: 0.0,
                spreadRadius: 0.0,
              ),
            ]
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20,),
                Align(
                  alignment: Alignment.center,
                  child: Container(
                    width: MediaQuery.of(context).size.width*.55,
                    height: MediaQuery.of(context).size.width*.40,
                    color: CommonColors.greyColor.withOpacity(.4),
                    child: Image.network(
                      "${controller.productInfoo[index].thumbnail}",
                      fit: BoxFit.fill,
                      loadingBuilder: (BuildContext context, Widget child,
                          ImageChunkEvent? loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 10,),
                Text("${controller.productInfoo[index].nameOfTool}",style: yellowText(18),),
                const SizedBox(height: 10,),
                ExpandableText("${controller.productInfoo[index].description}",
                  expandText: 'show more',
                  collapseText: 'show less',
                  maxLines: 1,
                  linkColor: Colors.blue,
                  style: TextStyle(
                      fontSize: 14,

                      fontWeight: FontWeight.bold,
                      color: Colors.white.withOpacity(0.5)
                  ), ),
              ],
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: EdgeInsets.only(bottom: 10),

                child: InkWell(
                  onTap: (){
                    openlink("${controller.productInfoo[index].urlLink}");
                  },
                  child: Text("Click here",

                    style: TextStyle(
                      fontSize: 18,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.bold,
                      color: CommonColors.yellowColor,
                      decoration: TextDecoration.underline,
                    ),),
                ),
              ),
            ),



          ],


        ),
      ),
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
                Text("${controller.productInfoo[index].nameOfTool}",style: whiteText(16),),
                Image.asset("assets/images/up_arrow.png",height: 18,color: Colors.transparent,),
              ],

            ),
          ),
          SizedBox(height: 5,),

          Container(


            padding: EdgeInsets.symmetric(horizontal: 8,vertical: 12),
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
                ExpandableText("${controller.productInfoo[index].description}",
                  expandText: 'show more',
                  collapseText: 'show less',
                  maxLines: 1,
                  linkColor: Colors.blue,
                  style: TextStyle(
                      fontSize: 16,

                      fontWeight: FontWeight.bold,
                      color: Colors.white.withOpacity(0.5)
                  ), ),
                SizedBox(height: 10,),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: InkWell(
                    onTap: (){
                      openlink("${controller.productInfoo[index].urlLink}");
                    },
                    child: Text("Click here",
                      style: TextStyle(
                          fontSize: 18,
                          fontStyle: FontStyle.italic,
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

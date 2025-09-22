import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/product_info_controller.dart';
import 'package:url_launcher/url_launcher.dart';

import '../utils/common.dart';
import '../utils/common_colors.dart';
import '../utils/utility.dart';
class ProductInformationScreen extends StatefulWidget {
  const ProductInformationScreen({Key? key}) : super(key: key);

  @override
  State<ProductInformationScreen> createState() => _ProductInformationScreenState();
}

class _ProductInformationScreenState extends State<ProductInformationScreen> {
  ProductInfoController controller = Get.put(ProductInfoController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.grey[850],
        title: Text(
          "Product Information",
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
      // body: Obx(() =>controller.isError.isTrue ? Common.errorData(): controller.isLoading.value?
      // const Center(child: CircularProgressIndicator()) :
      // SafeArea(
      //   child: Padding(
      //     padding: const EdgeInsets.symmetric(horizontal: 10.0),
      //     child: Column(
      //
      //       children: [
      //         SizedBox(height: 20,),
      //         Container(
      //           height: 70,
      //           padding: EdgeInsets.symmetric(horizontal: 15),
      //           decoration: BoxDecoration(
      //             color: CommonColors.greyColor,
      //             borderRadius: BorderRadius.circular(2)
      //           ),
      //           child: Row(
      //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //             children: [
      //               Row(
      //                 children: [
      //                   Text(
      //                     "Sort ",
      //                     style: whiteText(16),
      //                   ),
      //                   Icon(
      //                     Icons.sort,
      //                     color: Colors.green,
      //                   )
      //                 ],
      //               ),
      //               searchBox()
      //             ],
      //           ),
      //         ),
      //         SizedBox(height: 10,),
      //         Container(
      //           padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
      //           decoration: BoxDecoration(
      //               color: CommonColors.greyColor,
      //               borderRadius: BorderRadius.circular(10)
      //           ),
      //
      //           child: Column(
      //             children: [
      //               SizedBox(height: 20,),
      //               Row(
      //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //                 children: [
      //                   Text("Sr.No",style: yellowText(16),),
      //                   Text("Name Of Business",style: yellowText(16),),
      //                   Text("Sr.No",style: TextStyle(
      //                     color: Colors.transparent,
      //                     fontSize: 16,
      //
      //                   ),),
      //                 ],
      //               ),
      //               Divider(color: Colors.yellow[800],thickness: 3,),
      //
      //               SizedBox(height: 15,),
      //
      //
      //               Container(
      //                 height: 500,
      //                 child: ListView.separated(
      //                   itemCount: controller.productInfo.length,
      //                   itemBuilder: (context, index) {
      //                     return productInformationCell(index);
      //                   },
      //                   separatorBuilder: (context, index) {
      //                     return Divider(thickness: 1,color: Colors.yellow.withOpacity(0.6),);
      //                   },
      //                 ),
      //               ),
      //
      //
      //             ],
      //           ),
      //         )
      //
      //       ],
      //     ),
      //   ),
      // )),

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
              child:controller.productInfo.isEmpty ?
              Center(child: Text("No Catalogs found..",style: yellowText(18),))
                  :
              GridView.count(
                childAspectRatio: .6,
                // crossAxisCount is the number of columns
                crossAxisCount: 2,
                // This creates two columns with two items in each column
                children: List.generate(controller.productInfo.length, (index) {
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
                    child:FadeInImage(
                      image: NetworkImage("${controller.productInfo[index].thumbnail}"),
                      placeholder: const NetworkImage(
                          "https://static.vecteezy.com/system/resources/thumbnails/011/299/215/small/simple-loading-or-buffering-icon-design-png.png"),

                      imageErrorBuilder:
                          (context, error, stackTrace) {
                        return Image.asset(
                            'assets/images/maq.png',
                            fit: BoxFit.fitWidth);
                      },
                      fit: BoxFit.fitWidth,
                    )
                    // Image.network(
                    //   "${controller.productInfo[index].thumbnail}",
                    //   fit: BoxFit.fill,
                    //
                    //   loadingBuilder: (BuildContext context, Widget child,
                    //       ImageChunkEvent? loadingProgress) {
                    //     if (loadingProgress == null) return child;
                    //     return Center(
                    //       child: CircularProgressIndicator(
                    //         value: loadingProgress.expectedTotalBytes != null
                    //             ? loadingProgress.cumulativeBytesLoaded /
                    //             loadingProgress.expectedTotalBytes!
                    //             : null,
                    //       ),
                    //     );
                    //   },
                    // ),
                  ),
                ),
                const SizedBox(height: 10,),
                Text("${controller.productInfo[index].nameOfBusiness}",style: yellowText(16),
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


                  child:InkWell(
                    onTap: (){
                      controller.showDescrption(context,index);
                    },
                    child: Text(

                      "${controller.productInfo[index].description}",
                      style:  TextStyle(

                        fontSize: 12.0, color: Colors.white,
                      ),
                      maxLines: 6,
                      overflow: TextOverflow.ellipsis,

                    ),
                  ),)





                //   child:Expanded(
                //     flex: 1,
                //     child: SingleChildScrollView(
                //       scrollDirection: Axis.vertical,//.horizontal
                //       child: Text(
                //         "1 Description that is too long in text format(Here Data is coming from API) jdlksaf j klkjjflkdsjfkddfdfsdfds " +
                //             "2 Description that is too long in text format(Here Data is coming from API) d fsdfdsfsdfd dfdsfdsf sdfdsfsd d " +
                //             "3 Description that is too long in text format(Here Data is coming from API)  adfsfdsfdfsdfdsf   dsf dfd fds fs" +
                //             "4 Description that is too long in text format(Here Data is coming from API) dsaf dsafdfdfsd dfdsfsda fdas dsad" +
                //             "5 Description that is too long in text format(Here Data is coming from API) dsfdsfd fdsfds fds fdsf dsfds fds " +
                //             "6 Description that is too long in text format(Here Data is coming from API) asdfsdfdsf fsdf sdfsdfdsf sd dfdsf" +
                //             "7 Description that is too long in text format(Here Data is coming from API) df dsfdsfdsfdsfds df dsfds fds fsd" +
                //             "8 Description that is too long in text format(Here Data is coming from API)" +
                //             "9 Description that is too long in text format(Here Data is coming from API)" +
                //             "10 Description that is too long in text format(Here Data is coming from API)",
                //         style: new TextStyle(
                //           fontSize: 12.0, color: Colors.white,
                //         ),
                //       ),
                //     ),
                //
                //   // ExpandableText("${controller.productInfo[index].description}}" ,
                //   //   expandText: 'show more',
                //   //   collapseText: 'show less',
                //   //   maxLines: 3,
                //   //   linkColor: Colors.blue,
                //   //   style: TextStyle(
                //   //       fontSize: 14,
                //   //
                //   //       fontWeight: FontWeight.bold,
                //   //       color: Colors.white.withOpacity(0.5)
                //   //   ), ),
                //   // Expanded(
                //   //   flex: 1,
                //   //   child: SingleChildScrollView(
                //   //     scrollDirection: Axis.vertical,
                //   //     child: ExpandableText("${controller.productInfo[index].description}",
                //   //       expandText: 'show more',
                //   //       collapseText: 'show less',
                //   //       maxLines: 3,
                //   //       linkColor: Colors.blue,
                //   //       style: TextStyle(
                //   //           fontSize: 14,
                //   //
                //   //           fontWeight: FontWeight.bold,
                //   //           color: Colors.white.withOpacity(0.5)
                //   //       ), ),
                //   //   ),
                //   // ),
                // ),)
              ],
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: EdgeInsets.only(bottom: 10),

                child: InkWell(
                  onTap: (){
                    openlink("${controller.productInfo[index].urlLink}");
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
                Text("${controller.productInfo[index].nameOfBusiness}",style: whiteText(16),),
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
                Text("${controller.productInfo[index].description}",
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
                      openlink("${controller.productInfo[index].urlLink}");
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

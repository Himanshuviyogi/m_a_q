import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:math' as math;

import 'package:m_a_q/utils/common_colors.dart';
import 'package:m_a_q/utils/utility.dart';
import 'package:timeline_tile/timeline_tile.dart';
class TestScreem extends StatefulWidget {
  const TestScreem({Key? key}) : super(key: key);

  @override
  State<TestScreem> createState() => _TestScreemState();
}

class clipper extends CustomClipper<Path> {
  var radius=10.0;
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height);
    path.lineTo(size.width,size.height);
    path.lineTo(size.width,size.height-20);
    path.lineTo(size.height/2+20,0);

    //path.lineTo(size.width,size.height);

    // double factor = 20.0;
    // var path = Path();
    // path.lineTo(0, size.height - factor);
    // path.quadraticBezierTo(0, size.height, factor, size.height);
    // path.lineTo(size.width-factor, size.height);
    // path.lineTo(size.width, size.height);
    // path.lineTo(size.width, 0);
    // path.lineTo(factor, 0);
    // path.quadraticBezierTo(0, 0, 0, factor);
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}

class _TestScreemState extends State<TestScreem> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey.shade200,
        elevation: 5,
        title: Text(
          "Trend On Rent",
          style: TextStyle(
            color: CommonColors.pink,
            fontWeight:FontWeight.bold
          ),
        ),
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 180,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    border: Border.all(width: 2,color: Colors.pink),
                    borderRadius: BorderRadius.circular(10)
                ),

                child: Row(
                  children: [
                    ClipPath(
                      clipper:clipper(),
                      child: Container(
                        width: 180,
                        height: 180.0,

                        decoration: BoxDecoration(
                            color: Colors.pink,
                            borderRadius: BorderRadius.circular(10)
                        ),

                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(

                            padding: const EdgeInsets.only(left: 20,top: 5),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(CupertinoIcons.cart,color: Colors.white,),
                                Container(
                                  width: 120,
                                  child: Center(
                                    child: const Text(
                                      "In the transit",
                                      maxLines: 2,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),



                      ),
                    ),
                    Container(

                      padding: EdgeInsets.only(left: 10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 120,
                            child: Center(
                              child:  Text(
                                "Delivery Expected On",
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                style: TextStyle(
                                    color: Colors.pink,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18
                                ),
                              ),
                            ),

                          ),
                          SizedBox(height: 8,),
                          Row(
                            children: [
                              Text(

                                convertToDateFormat("13122023"),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                style: TextStyle(
                                    color: Colors.black.withOpacity(.8),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ListView(
                  children: [
                   myTimeLineTile(true,false,true,"Order placed at 5 pm"),
                   myTimeLineTile(false,false,true,"Order shiped."),
                   myTimeLineTile(false,false,true,"Out for delivery"),
                   myTimeLineTile(false,true,false,"delivered"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String convertToDateFormat(String inputString) {
    // Parse the input string to get day, month, and year components
    int day = int.parse(inputString.substring(0, 2));
    int month = int.parse(inputString.substring(2, 4));
    int year = int.parse(inputString.substring(4));

    // Create a DateTime object with the extracted components
    DateTime dateTime = DateTime(year, month, day);

    // Format the DateTime object as a string in "dd-MM/yyyy" format
    String formattedDate = "${dateTime.day.toString().padLeft(2, '0')}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.year}";

    return formattedDate;
  }

  Widget loginWidget(){
    return Center(

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14.0,vertical: 24),
          width: MediaQuery.of(context).size.width,
          height: 210,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[300],boxShadow: [
            BoxShadow(
              color: CommonColors.pink.withOpacity(.4),
              offset: const Offset(
                5.0,
                5.0,
              ),
              blurRadius: 10.0,
              spreadRadius: .1,
            ),
            BoxShadow(
              color: CommonColors.pink.withOpacity(.2),
              offset: const Offset(
                -5.0,
                -5.0,
              ),
              blurRadius: 10.0,
              spreadRadius: .8,
            ),//BoxShadow
            const BoxShadow(
              color: Colors.white,
              offset: Offset(0.0, 0.0),
              blurRadius: 0.0,
              spreadRadius: 0.0,
            ),
          ]
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children:  [
              Text("You are not logged in.Please login to proceed !",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black.withOpacity(.8),
                  fontWeight: FontWeight.bold,
                  fontSize: 22,

                ),),
              const SizedBox(height: 20),
              ElevatedButton(

                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,
                      fixedSize: Size(130, 40)

                  ),
                  onPressed: () {  },
                  child:Text(
                    "Login",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,

                    ),
                  )),
            ],
          ),
        ),
      ),
      // child: Row(
      //   mainAxisAlignment: MainAxisAlignment.center,
      //   children: [
      //
      //     Stack(alignment: Alignment.center,
      //       children:[
      //         Container(
      //           width: 40,
      //           height: 40,
      //           decoration: BoxDecoration(
      //             //  borderRadius: BorderRadius.circular(10),
      //               border: Border.all(
      //                   color: Colors.black.withOpacity(.6),
      //                   width: 1
      //               )
      //           ),
      //           child: Visibility(
      //             visible: true,
      //             child: Center(
      //               child: Transform.rotate(
      //                 angle:math.pi/4,
      //
      //                 child: Transform.scale(
      //                   scaleX: 1.38,
      //                   child: Divider(
      //
      //                     height: 6,
      //
      //                     color: Colors.black.withOpacity(.5),
      //                     thickness: 1,
      //                   ),
      //                 ),
      //               ),
      //             ),
      //           ),
      //         ),
      //         Text("S",style: TextStyle(
      //           fontSize: 18
      //         ),)
      //       ]
      //     ),
      //     SizedBox(width: 10),
      //     Stack(alignment: Alignment.center,
      //       children:[
      //         Container(
      //           width: 100,
      //           height: 40,
      //           decoration: BoxDecoration(
      //              // borderRadius: BorderRadius.circular(10),
      //               border: Border.all(
      //                   color: Colors.black.withOpacity(.6),
      //                   width: 1
      //               )
      //           ),
      //           child: Visibility(
      //             visible: true,
      //             child: Center(
      //               child: Transform.rotate(
      //                 angle:math.pi/8.8,
      //
      //                 child: Transform.scale(
      //                   scaleX: 1.07,
      //                   child: Divider(
      //
      //                     color: Colors.black.withOpacity(.5),
      //                     thickness: 1,
      //                   ),
      //                 ),
      //               ),
      //             ),
      //           ),
      //         ),
      //         Text("One Size",style: TextStyle(
      //           fontSize: 18
      //         ),)
      //       ]
      //     ),
      //   ],
      // ),
    );
  }

  Widget  myTimeLineTile(bool isfirst,bool islast,bool isPast,String data){
    return  Container(
      height: 180,
      child: TimelineTile(

        isFirst:  isfirst,
        isLast: islast,
        beforeLineStyle: LineStyle(color: isPast? CommonColors.pink:CommonColors.pink.withOpacity(.4)),
        indicatorStyle: IndicatorStyle(
          width: 20,
          color:isPast? CommonColors.pink:CommonColors.pink.withOpacity(.6),
          iconStyle: IconStyle(
            iconData: Utility.done ,
            color:isPast? Colors.white:Colors.white.withOpacity(0) ,
            fontSize: 16
          ),

        ),
        endChild: Padding(

          padding: const EdgeInsets.symmetric(horizontal: 18.0,vertical: 10),
          child: Container(
            height: 80,
            padding: EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color:isPast?  Colors.pink.withOpacity(.3):Colors.pink.withOpacity(.1),boxShadow: [
              BoxShadow(
                color: CommonColors.pink.withOpacity(.4),
                offset: const Offset(
                  5.0,
                  5.0,
                ),
                blurRadius: 10.0,
                spreadRadius: .1,
              ),
              BoxShadow(
                color: CommonColors.pink.withOpacity(.1),
                offset: const Offset(
                  -5.0,
                  -5.0,
                ),
                blurRadius: 10.0,
                spreadRadius: .8,
              ),//BoxShadow
              const BoxShadow(
                color: Colors.white,
                offset: Offset(0.0, 0.0),
                blurRadius: 0.0,
                spreadRadius: 0.0,
              ),
            ]
            ),
            child: Center(
              child: Text(
                data,
                style: TextStyle(
                  fontWeight: FontWeight.bold,fontSize: 16,
                  color: Colors.black.withOpacity(.5)
                ),
              ),
            ),


          ),
        ),
      ),
    );
  }
}

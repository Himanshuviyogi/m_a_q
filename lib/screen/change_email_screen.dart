import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:m_a_q/controllers/change_email_controller.dart';
import 'package:m_a_q/controllers/login_controller.dart';
import 'package:get/get.dart';
import 'package:m_a_q/screen/signup_screen.dart';
import 'package:m_a_q/utils/common_colors.dart';

class ChangeEmailScreen extends StatefulWidget {
  const ChangeEmailScreen({Key? key}) : super(key: key);

  @override
  State<ChangeEmailScreen> createState() => _ChangeEmailScreenState();
}

class _ChangeEmailScreenState extends State<ChangeEmailScreen> {

  ChangeEmailController controller = Get.put(ChangeEmailController());
  final form2 = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {

    // TODO: implement build
    return WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(



        backgroundColor: Colors.black,
        body: SafeArea(
            child: SingleChildScrollView(
              child:Padding(

                padding: const EdgeInsets.symmetric(
                    horizontal: 30, vertical: 30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    SizedBox(
                      height: 80,
                    ),
                    Align(
                      alignment: Alignment.center,

                      child: Container(
                          height: 80,
                          child: Image.asset("assets/images/maq.png")),
                    ),
                    SizedBox(
                      height: 60,
                    ),
                    const Text(
                      "Change Email",
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 28
                      ),
                    ),
                    SizedBox(
                      height: 40,
                    ),
                    Form(
                      key: form2,
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [


                            //Email field........
                            TextFormField(
                                keyboardType: TextInputType.emailAddress,
                                controller: controller.emailController,
                                validator: (value) {
                                  if (controller.emailController.text.isEmpty) {
                                    return 'Current Email is required';
                                  }
                                },
                                style:const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold
                                ),
                                decoration:  InputDecoration(
                                  labelText: "Current email id",
                                  labelStyle: TextStyle(
                                      color: Colors.white.withOpacity(.5),
                                      fontWeight: FontWeight.bold
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      width: 1, //<-- SEE HERE
                                      color: Colors.yellow.shade500,

                                    ),
                                  ),
                                  prefixIcon: Icon(Icons.alternate_email,color: Colors.grey.shade500,),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      width: 1, //<-- SEE HERE
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                )
                            ),
                            SizedBox(height: 4,),
                            TextFormField(
                                keyboardType: TextInputType.emailAddress,
                                controller: controller.newEmailController,
                                validator: (value) {
                                  if (controller.newEmailController.text.isEmpty) {
                                    return 'New email is required';
                                  }
                                },
                                style:const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold
                                ),
                                decoration:  InputDecoration(
                                  labelText: "New email ",
                                  labelStyle: TextStyle(
                                      color: Colors.white.withOpacity(.5),
                                      fontWeight: FontWeight.bold
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      width: 1, //<-- SEE HERE
                                      color: Colors.yellow.shade500,

                                    ),
                                  ),
                                  prefixIcon: Icon(Icons.alternate_email,color: Colors.grey.shade500,),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      width: 1, //<-- SEE HERE
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                )
                            ),
                            SizedBox(height: 4,),
                            TextFormField(
                                keyboardType: TextInputType.text,
                                controller: controller.reasonController,
                                validator: (value) {
                                  if (controller.reasonController.text.isEmpty) {
                                    return 'Reason is required';
                                  }
                                },
                                maxLines: 8,
                                minLines: 1,
                                style:const TextStyle(
                                    color: Colors.white,

                                    fontWeight: FontWeight.bold
                                ),
                                decoration:  InputDecoration(
                                  labelText: "Enter reason",
                                  labelStyle: TextStyle(
                                      color: Colors.white.withOpacity(.5),
                                      fontWeight: FontWeight.bold
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      width: 1, //<-- SEE HERE
                                      color: Colors.yellow.shade500,

                                    ),
                                  ),
                                  prefixIcon: Icon(Icons.alternate_email,color: Colors.grey.shade500,),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      width: 1, //<-- SEE HERE
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                )
                            ),


                            const SizedBox(height: 20,),



                            Align(
                              alignment: Alignment.center,


                              child: ElevatedButton(
                                  onPressed: (){
                                    if(form2.currentState!.validate()){
                                      controller.changeEmailRequest(context);
                                    }

                                  },
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor:CommonColors.yellowColor,
                                      fixedSize: Size(140, 50)

                                  ),
                                  child: const Text(
                                    "Submit",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,

                                    ),
                                  )),
                            ),
                            const SizedBox(height: 20,),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Text(
                                  "Have Account?",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                SizedBox(width: 6,),
                                InkWell(
                                  onTap: (){
                                    Get.back();
                                  },
                                  child: Text(
                                    " Login",
                                    style: TextStyle(
                                      color: Colors.purple[500],
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ],

                            ),

                            SizedBox(height: 20,),



                            //
                            // Align(
                            //   alignment: Alignment.center,
                            //   child: Container(
                            //     width: 250,
                            //     child: OutlinedButton(
                            //         onPressed: controller.googleSignUp,
                            //         style: OutlinedButton.styleFrom(
                            //           shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(26))),
                            //           side: const BorderSide(
                            //             width: 1.0,color: Colors.yellow,
                            //
                            //           ),
                            //
                            //         ),
                            //         child: Container(
                            //           child: Row(
                            //             mainAxisAlignment: MainAxisAlignment.center,
                            //             children: [
                            //               Container(
                            //
                            //
                            //                 child: Image.network(
                            //                     'http://pngimg.com/uploads/google/google_PNG19635.png',
                            //                     fit:BoxFit.cover
                            //                 ),
                            //                 height: 20,
                            //                 width: 20,
                            //                 margin: EdgeInsets.symmetric(horizontal: 10),
                            //               ),
                            //               const Text(
                            //                 "Login with google",
                            //                 style: TextStyle(
                            //                     color: Colors.white,
                            //                     fontWeight: FontWeight.bold,
                            //                     fontSize: 15
                            //                 ),
                            //               )
                            //             ],
                            //           ),
                            //         )),
                            //   ),
                            // )





                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )))
    );
  }
  //
  // showForgotDialogue(){
  //   Get.dialog(Dialog(
  //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
  //     elevation: 0.0,
  //     backgroundColor: Colors.transparent,
  //     child: dialogContent(context),
  //   ));
  // }
  //
  // Widget dialogdContent(BuildContext context) {
  //   return Container(
  //
  //
  //
  //     child: Stack(
  //       children: <Widget>[
  //         Container(
  //           width: MediaQuery.of(context).size.width,
  //           padding: const EdgeInsets.only(
  //             top: 18.0,
  //           ),
  //           height: 250,
  //           margin: const EdgeInsets.only(top: 13.0,right: 8.0),
  //           decoration: BoxDecoration(
  //               color: Colors.grey.shade700,
  //               shape: BoxShape.rectangle,
  //               borderRadius: BorderRadius.circular(16.0),
  //               boxShadow: const <BoxShadow>[
  //                 BoxShadow(
  //                   color: Colors.black26,
  //                   blurRadius: 0.0,
  //                   offset: Offset(0.0, 0.0),
  //                 ),
  //               ]),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             crossAxisAlignment: CrossAxisAlignment.stretch,
  //             children: <Widget>[
  //               const SizedBox(
  //                 height: 20.0,
  //               ),
  //                Center(
  //                   child: Padding(
  //                     padding: EdgeInsets.all(10.0),
  //                     child: GestureDetector(
  //                       onTap: controller.onSendOtp,
  //                       child: Text(
  //                           "Forget Passwordd",
  //                           style:TextStyle(
  //                               fontSize: 26.0,
  //                               color: Colors.white,
  //                               fontWeight: FontWeight.bold
  //
  //                           )),
  //                     ),
  //                   )//
  //               ),
  //               Padding(
  //                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
  //                 child: TextFormField(
  //                     keyboardType: TextInputType.emailAddress,
  //                     controller: controller.dialogEmailController,
  //                     validator: (value) {
  //                       if (controller.dialogEmailController.text.isEmpty) {
  //                         return 'Email is required';
  //                       }
  //                     },
  //                     style:const TextStyle(
  //                         color: Colors.white,
  //                         fontWeight: FontWeight.bold
  //                     ),
  //                     decoration:  InputDecoration(
  //                       labelText: "Email ID",
  //                       labelStyle: TextStyle(
  //                           color: Colors.white.withOpacity(.5),
  //                           fontWeight: FontWeight.bold
  //                       ),
  //                       focusedBorder: UnderlineInputBorder(
  //                         borderSide: BorderSide(
  //                           width: 1, //<-- SEE HERE
  //                           color: Colors.yellow.shade500,
  //
  //                         ),
  //                       ),
  //                       prefixIcon: Icon(Icons.alternate_email,color: Colors.grey.shade500,),
  //                       enabledBorder: UnderlineInputBorder(
  //                         borderSide: BorderSide(
  //                           width: 1, //<-- SEE HERE
  //                           color: Colors.grey.shade500,
  //                         ),
  //                       ),
  //                     )
  //                 ),
  //               ),
  //               const SizedBox(height: 24.0),
  //               Align(
  //                 alignment: Alignment.center,
  //                 child: ElevatedButton(
  //                     onPressed: (){
  //                       Navigator.pop(context);
  //                     },
  //                     style: ElevatedButton.styleFrom(
  //                         backgroundColor: Colors.pink,
  //                         fixedSize: Size(140, 50)
  //
  //                     ),
  //                     child: const Text(
  //                       "Send Otp",
  //                       style: TextStyle(
  //                         fontWeight: FontWeight.bold,
  //                         fontSize: 22,
  //
  //                       ),
  //                     )),
  //               ),
  //             ],
  //           ),
  //         ),
  //         Positioned(
  //           right: 0.0,
  //           child: GestureDetector(
  //             onTap: (){
  //               Navigator.of(context).pop();
  //             },
  //             child: Align(
  //               alignment: Alignment.topRight,
  //               child: CircleAvatar(
  //                 radius: 14.0,
  //                 backgroundColor: Colors.white,
  //                 child: Icon(Icons.close, color: Colors.green),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _commonPadding() {
    return const Padding(padding: EdgeInsets.symmetric(vertical: 10));
  }
}

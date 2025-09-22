import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:m_a_q/controllers/incentive_controller.dart';
import 'package:m_a_q/controllers/product_info_controller.dart';
import 'package:m_a_q/controllers/profile_controller.dart';
import 'package:url_launcher/url_launcher.dart';

import '../utils/common.dart';
import '../utils/common_colors.dart';
import '../utils/utility.dart';
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  ProfileController controller = Get.put(ProfileController());
  final form2 = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: Colors.grey[850],
        title: Text(
          "Edit Profile",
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
        //
        //     },
        //     icon: const Icon(Icons.arrow_back_ios),
        //   ),
        // ),
        // leadingWidth: 28,
        actions: <Widget>[
          IconButton(
            icon: const Icon(
              Icons.notifications,
              color: Colors.white,
            ),
            onPressed: () {
              controller.mobileController.text = "3333";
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
      body: Obx(() =>controller.isError.isTrue ? Common.errorData(): controller.isLoading.isTrue?
      const Center(child: CircularProgressIndicator()) :
      SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Form(
            key: form2,
            child: Column(
              
              children: [
                // SizedBox(height: 10,),
                // Align(alignment: Alignment.centerRight,
                //     child: Icon(Icons.edit,color: CommonColors.yellowColor,size: 30,)),
                // SizedBox(height: 10,),
                // CircleAvatar(maxRadius: 50,
                //   backgroundColor: CommonColors.yellowColor,
                //   minRadius: 48, // Image radius
                //   backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXkn0SFWbswAlDK1TAgGt-w4vNolds-yFjJRa8qlRAlnfGtttE6Xq1-pPZ8oz-zSr65E8&s'),
                // ),
                // SizedBox(height: 10,),
                // Text("HHHHH",style: whiteText(20),),
                // SizedBox(height: 10,),
                // Text("Advisor",style: TextStyle(
                //     color: CommonColors.green,
                //     fontSize: 14,
                //     fontWeight: FontWeight.bold),),



                SizedBox(height: 10,),
                
                dataaValue("First Name", "@GHHHHH",controller.firstNameController),
                dataaValue("Last Name", "@GHHHHH",controller.lastNameController),
                //dataaValue("User Name", "@GHHHHH",controller.userNameController),
                //dataaValue("Email Id", "@GHHHHH",controller.emailController),


                
                countryDataValue("Mobile No", "@GHHHHH",controller.mobileController),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("External Link",style: TextStyle(
                        color: CommonColors.yellowColor,
                        fontSize: 24,
                        fontWeight: FontWeight.bold),),
                  ),
                ),

                dataValue("FaceBook", "www.facebook.com",controller.facebookController),
                dataValue("Youtube", "www.youtube.com",controller.youtubeController),
                dataValue("Instagram", "@GHHHHH",controller.instagramController),
                dataValue("Linkedin", "@GHHHHH",controller.linkedinController),
                dataValue("Twitter", "@GHHHHH",controller.twitterController),
                dataValue("Website", "@GHHHHH",controller.websiteController),
                SizedBox(height: 8,),
                
                // Align(alignment: Alignment.center,
                //     child: Text("Uploade Image",style: whiteText(18))),



                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0,horizontal: 20),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white
                      ),
                      borderRadius: BorderRadius.circular(15)
                    ),
                    child: GestureDetector(
                        onTap: () {
                          controller.getImageGallery();
                        },
                        child:
                        Center(
                          child: Column(
                            children: [
                              Icon(Icons.upload,size: 30,color: CommonColors.yellowColor,),
                              Text("Upload Image ",style: blurrText(16))
                            ],
                          ),
                        )),


                  ),
                ),
            ElevatedButton(
                onPressed: (){
                  if(form2.currentState!.validate()){
                    controller.editprofileData();
                  }


                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: CommonColors.yellowColor,
                    fixedSize: Size(140, 50)

                ),
                child: Text(
                  "Save",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,

                  ),
                )),

                SizedBox(height: 50,)

              ],

            ),
          ),
        ),
      )),
    );
  }
  Widget dataaValue(String keyDATA,String labelText,TextEditingController controllerr,{TextInputType? inputType = TextInputType.text}){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(width: MediaQuery.of(context).size.width*.33,
              child: Text(keyDATA,style: blurrText(18),)),
          Container(
            width: MediaQuery.of(context).size.width*.58,
            height: 50,
            child: TextFormField(
                controller: controllerr,
                keyboardType: TextInputType.text,
                //controller: controller.userNameController,
                // validator: (value) {
                //   if (controller.userNameController.text.isEmpty) {
                //     return 'Username is required';
                //   }
                // },

                style:const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12

                ),
                validator: (value) {

                  if (value?.isEmpty ?? true) {
                    return '${keyDATA} is required!';
                  }
                },

                decoration:  InputDecoration(
                  labelText: keyDATA,
                  errorStyle: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 8
                  ),
                  labelStyle: TextStyle(
                      color: Colors.white.withOpacity(.5),
                      fontWeight: FontWeight.bold,
                      fontSize: 12
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1, //<-- SEE HERE
                      color: Colors.yellow.shade500,

                    ),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1, //<-- SEE HERE
                      color: Colors.yellow.shade500,

                    ),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1, //<-- SEE HERE
                      color: Colors.yellow.shade500,

                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1, //<-- SEE HERE
                      color: Colors.grey.shade500,

                    ),
                  ),
                )
            ),
          ),


        ],
      ),
    );
  }

Widget countryDataValue(String keyDATA,String labelText,TextEditingController controllerr){
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        Container(width: MediaQuery.of(context).size.width*.33,
            child: Text(keyDATA,style: blurrText(18),)),
        Container(
          width: MediaQuery.of(context).size.width*.58,
          height: 80,
          child: IntlPhoneField(
            controller: controllerr,
            style: TextStyle(
              color: Colors.white
            ),
            dropdownIconPosition: IconPosition.trailing,
            showDropdownIcon: false,
            dropdownTextStyle: TextStyle(
              color: Colors.white
            ),
            onChanged: (phone) {
              controller.countryCode.value = phone.countryCode;
            },
            validator: (value) {
              if (value?.number.isEmpty ?? true) {
                return 'Phone number is required!';
              }
              return null;
            },
            onCountryChanged: (country) {
              print('Country changed to: ' + country.code);
            },
            flagsButtonMargin: EdgeInsets.only(left: 10,right: 0),
            //inputFormatters: [LengthLimitingTextInputFormatter(10)],

            decoration:  InputDecoration(
              labelText: keyDATA,
              labelStyle: TextStyle(
                  color: Colors.white.withOpacity(.5),
                  fontWeight: FontWeight.bold,
                  fontSize: 12
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  width: 1, //<-- SEE HERE
                  color: Colors.yellow.shade500,

                ),
              ),

              focusedErrorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  width: 1, //<-- SEE HERE
                  color: Colors.yellow.shade500,

                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  width: 1, //<-- SEE HERE
                  color: Colors.grey.shade500,

                ),
              ),
            ),
            //initialCountryCode: '',
            initialValue: controller.countryCode.value,

          ),
        ),


      ],
    ),
  );

}
  Widget mobileDataValue(String keyDATA,String labelText,TextEditingController controllerr,{TextInputType? inputType = TextInputType.text}){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(width: MediaQuery.of(context).size.width*.33,
              child: Text(keyDATA,style: blurrText(18),)),
          Container(
            width: MediaQuery.of(context).size.width*.55,
            height: 40,
            child: TextFormField(
                controller: controllerr,
                //how maxLength: 10,
                //maxLength: 10,
                inputFormatters: [LengthLimitingTextInputFormatter(10)],

                keyboardType: TextInputType.number,
                //controller: controller.userNameController,
                // validator: (value) {
                //   if (controller.userNameController.text.isEmpty) {
                //     return 'Username is required';
                //   }
                // },
                style:const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12

                ),
                decoration:  InputDecoration(
                  labelText: keyDATA,
                  labelStyle: TextStyle(
                      color: Colors.white.withOpacity(.5),
                      fontWeight: FontWeight.bold,
                      fontSize: 12
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1, //<-- SEE HERE
                      color: Colors.yellow.shade500,

                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1, //<-- SEE HERE
                      color: Colors.grey.shade500,

                    ),
                  ),
                )
            ),
          ),


        ],
      ),
    );
  }

  Widget dataValue(String keyDATA,String labelText,TextEditingController controllerr,{TextInputType? inputType = TextInputType.text}){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(width: 125,
              child: Text(keyDATA,style: blurrText(18),)),
          Container(
            width: 240,
            height: 50,
            child: TextFormField(
              controller: controllerr,
            keyboardType: TextInputType.text,
            maxLines: 1,
            //controller: controller.userNameController,
            // validator: (value) {
            //   if (controller.userNameController.text.isEmpty) {
            //     return 'Username is required';
            //   }
            // },
            style:const TextStyle(

                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12

            ),
            decoration:  InputDecoration(
              labelText: keyDATA,
              isDense: true,
              labelStyle: TextStyle(
                  color: Colors.white.withOpacity(.5),
                  fontWeight: FontWeight.bold,
                fontSize: 12
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  width: 1, //<-- SEE HERE
                  color: Colors.yellow.shade500,

                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  width: 1, //<-- SEE HERE
                  color: Colors.grey.shade500,

                ),
              ),
            )
      ),
          ),

          
        ],
      ),
    );
  }

  TextStyle whiteText(double size) {
    return TextStyle(
        color: Colors.white,
        fontSize: size,
        fontWeight: FontWeight.bold);
  }

  TextStyle blurrText(double size) {
    return TextStyle(
        color: Colors.white.withOpacity(.6),
        fontSize: size,
        fontWeight: FontWeight.bold);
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

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/incentive_controller.dart';
import 'package:m_a_q/controllers/product_info_controller.dart';
import 'package:m_a_q/controllers/profile_controller.dart';
import 'package:m_a_q/screen/edit_profile_screen.dart';
import 'package:url_launcher/url_launcher.dart';

import '../utils/common.dart';
import '../utils/common_colors.dart';
import '../utils/utility.dart';
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        centerTitle: false,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.grey[850],
        title: Text(
          "Profile",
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
        // leadingWidth: 28,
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
          //     Icons.refresh,
          //     color: Colors.green,
          //   ),
          //   onPressed: () {
          //     controller.getprofileData();
          //   },
          // ),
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
      
      bottomNavigationBar: Common.bottomNav(3),
      body: Obx(() =>controller.isError.isTrue ? Common.errorData(): controller.isLoading.isTrue?
      const Center(child: CircularProgressIndicator()) :
      SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(
            
            children: [
              Visibility(
                visible: false,
                  child: Text(controller.value.string)),
              SizedBox(height: 10,),
              // Align(
              //   alignment: Alignment.centerRight,
              //   child: ElevatedButton(
              //       onPressed: (){
              //         controller.firstNameController.text = "hello";
              //         //controller.firstNameController.text = controller.profileInfo.name ?? "";
              //         controller.lastNameController.text = controller.profileInfo.lastName ?? "";
              //         controller.userNameController.text = controller.profileInfo.userName ?? "";
              //         controller.mobileController.text = controller.profileInfo.phoneNo ?? "";
              //         controller.emailController.text = controller.profileInfo.email ?? "";
              //         controller.facebookController.text = controller.profileInfo.facebook ?? "";
              //         controller.youtubeController.text = controller.profileInfo.youtube ?? "";
              //         controller.twitterController.text = controller.profileInfo.twitter ?? "";
              //         controller.instagramController.text = controller.profileInfo.instagram ?? "";
              //         controller.linkedinController.text = controller.profileInfo.linkedin ?? "";
              //         controller.websiteController.text = controller.profileInfo.website ?? "";
              //         Get.to(EditProfileScreen());
              //       },
              //       style: ElevatedButton.styleFrom(
              //           backgroundColor: Colors.pink[900],
              //           fixedSize: Size(140, 50)
              //
              //       ),
              //       child: const Text(
              //         "Edit",
              //         style: TextStyle(
              //           fontWeight: FontWeight.bold,
              //           fontSize: 22,
              //
              //         ),
              //       )),),
              Align(alignment: Alignment.centerRight,
                  child: IconButton(
                    icon :Icon(Icons.edit,color: CommonColors.yellowColor,size: 30,), onPressed: () {
                     // controller.firstNameController.text = "hello";
                    controller.firstNameController.text = controller.profileInfo.name ?? "";
                    controller.lastNameController.text = controller.profileInfo.lastName ?? "";
                    controller.userNameController.text = controller.profileInfo.userName ?? "";
                    controller.mobileController.text = controller.profileInfo.phoneNo ?? "";
                    controller.emailController.text = controller.profileInfo.email ?? "";
                    controller.facebookController.text = controller.profileInfo.facebook ?? "";
                    controller.youtubeController.text = controller.profileInfo.youtube ?? "";
                    controller.twitterController.text = controller.profileInfo.twitter ?? "";
                    controller.instagramController.text = controller.profileInfo.instagram ?? "";
                    controller.linkedinController.text = controller.profileInfo.linkedin ?? "";
                    controller.websiteController.text = controller.profileInfo.website ?? "";
                      Get.to(EditProfileScreen()); },)),
              SizedBox(height: 10,),

              controller.imageUrl.isEmpty ||  controller.imageUrl.value == "http://43.231.127.206/maq/assets/images/logo.png" ? Container(
                height: 100,
                padding: EdgeInsets.all(15),
                width: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.grey.withOpacity(.4),
                ),
                child: Image.network(
                  "http://43.231.127.206/maq/assets/images/logo.png",
                  fit: BoxFit.fill,
                ),

              ):
              CircleAvatar(maxRadius: 50,
                backgroundColor: CommonColors.yellowColor.withOpacity(.4),
                minRadius: 48, // Image radius
                backgroundImage: NetworkImage(controller.imageUrl.value),
              ),

              SizedBox(height: 10,),
              Text("${controller.profileInfo.name ?? ""} ${controller.profileInfo.lastName ?? ""}",style: whiteText(20),),
              SizedBox(height: 10,),
              Text("Rank : ${controller.profileInfo.rank ?? ""}",style: TextStyle(
                  color: CommonColors.green,
                  fontSize: 14,
                  fontWeight: FontWeight.bold),),



              SizedBox(height: 10,),
              dataValue("User Name", controller.profileInfo.userName ?? ""),
              emailValue("Email Id", controller.profileInfo.email ?? ""),
              dataValue("Mobile No", (controller.profileInfo.countryCode ?? "") + (controller.profileInfo.phoneNo ?? "")),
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

              dataValue("FaceBook", controller.profileInfo.facebook ?? ""),
              dataValue("Youtube", controller.profileInfo.youtube ?? ""),
              dataValue("Instagram", controller.profileInfo.instagram ?? ""),
              dataValue("Linkedin", controller.profileInfo.linkedin ?? ""),
              dataValue("Twitter", controller.profileInfo.twitter ?? ""),
              dataValue("Website", controller.profileInfo.website ?? ""),


          
            ],
          ),
        ),
      )),
    );
  }

  Widget dataValue(String keyDATA,String value){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5,horizontal: 5),
      child: Row(
        children: [
          Container(width: 125,
              child: Text(keyDATA,style: blurrText(18),)),
          Flexible(
            child: Container(
              width: MediaQuery.of(context).size.width-140,
                child: Text(value ==""?"No Data":value,style: value ==""? blurrText(18):whiteText(18),)),
          ),
        ],
      ),
    );
  }
  Widget emailValue(String keyDATA,String value){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5,horizontal: 5),
      child: Row(
        children: [
          Container(width: 125,
              child: Text(keyDATA ,style: blurrText(18),)),
          Flexible(
            child: Container(
                width: MediaQuery.of(context).size.width-150,
                child: Text(value ==""?"No Data":value,style: value ==""? blurrText(18):whiteText(18),)),
          ),
          SizedBox(width: 10),
          InkWell(
            onTap: controller.editEmail,
            child: Center(
              child:  Icon(

                Icons.edit,color: Colors.yellow,
                size: 25,

              ),
            ),
          )
          // Container(
          //   color: Colors.greenAccent,
          //   height: 25,
          //   child: Center(
          //     child: IconButton(onPressed: controller.editEmail, icon: Icon(
          //
          //       Icons.edit,color: Colors.yellow,
          //       size: 25,
          //
          //     )),
          //   ),
          // )
        ],
      ),
    );
  }

  TextStyle whiteText(double size) {
    return TextStyle(
        color: Colors.white,
        fontSize: size,

        overflow: TextOverflow.ellipsis,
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

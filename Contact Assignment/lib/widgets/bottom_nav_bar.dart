import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import '../utils/app_colors.dart';
import '../utils/app_fonts.dart';
import 'app_text_field.dart';
import 'contact_info.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  File? image;

  final ImagePicker picker = ImagePicker();

  List<String> imagesPaths = [];

  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController phone = TextEditingController();

  bool nameValid = true;
  bool emailValid = true;
  bool phoneValid = true;

  Future<void> pickImageFromDevice() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    AppTextField textField1 = AppTextField(
      hintText: "Enter User Name",
      control: name,
      onchanged: (value) {
        setState(() {});
      },
      errorMessage: nameValid ? "" : "Enter the Name",
    );
    AppTextField textField2 = AppTextField(
      hintText: "Enter User Email",
      control: email,
      onchanged: (value) {
        setState(() {});
      },
      errorMessage: emailValid ? "" : "Enter Valid Email",
    );
    AppTextField textField13 = AppTextField(
      hintText: "Enter User Phone",
      control: phone,
      onchanged: (value) {
        setState(() {});
      },
      errorMessage: phoneValid ? "" : "Enter Valid Phone Number",
    );

    return Stack(
      children: [
        Container(
          height: MediaQuery.sizeOf(context).height / 1.8,
          decoration: BoxDecoration(
            color: AppColors.darkBlue,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(50),
              topLeft: Radius.circular(50),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              Expanded(
                child: IntrinsicHeight(
                  child: Row(
                    children: [
                      AspectRatio(
                        aspectRatio: 1,
                        child: InkWell(
                          onTap: () {
                            pickImageFromDevice();
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.gold,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(30),
                              child: image == null
                                  ? Lottie.asset(
                                      "assets/animation/image_picker.json",
                                    )
                                  : Image.file(
                                      image!,
                                      width: double.infinity,
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name.text.isNotEmpty ? name.text : "User Name",
                                style: AppFonts.titleMedium(),
                              ),
                              Divider(color: AppColors.gold, thickness: 2),
                              Text(
                                email.text.isNotEmpty
                                    ? email.text
                                    : "example@email.com",
                                style: AppFonts.titleMedium(),
                              ),
                              Divider(color: AppColors.gold, thickness: 2),
                              Text(
                                phone.text.isNotEmpty
                                    ? phone.text
                                    : "+200000000000",
                                style: AppFonts.titleMedium(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                spacing: 8,
                children: [
                  textField1.createTextField(),
                  textField2.createTextField(),
                  textField13.createTextField(),
                ],
              ),
              FilledButton(
                onPressed: () {
                  if (validateInput()) {
                    final info = ContactInfo(
                      name: name.text,
                      email: email.text,
                      phone: phone.text,
                      image: image,
                    );

                    Navigator.pop(context, info);
                  }
                },
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.gold,
                  foregroundColor: AppColors.darkBlue,
                  padding: EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  "Enter user",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  bool validateInput() {
    nameValid = name.text.isEmpty ? false : true;
    emailValid = RegExp(r'^^[A-Za-z][\w\d]*@gmail.com$').hasMatch(email.text);
    phoneValid = RegExp(r'^\+20\d{10}$').hasMatch(phone.text);
    setState(() {});
    return nameValid && emailValid && phoneValid;
  }
}

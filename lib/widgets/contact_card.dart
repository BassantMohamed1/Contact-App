import 'package:contact/utils/app_colors.dart';
import 'package:contact/widgets/contact_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ContactCard extends StatelessWidget {
  final ContactInfo info;
  final int id;
  final void Function(int id) deleteContact;
  const ContactCard({required this.info, super.key, required this.id, required this.deleteContact});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        children: [
          Container(color: AppColors.gold),
          Column(
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: Stack(
                  children: [
                    (info.image == null) ?
                        Image.asset("assets/images/empty_profile_image.jpg")
                    :Image.file(
                      info.image!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Container(
                        margin: EdgeInsets.all(8),
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.gold,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          info.name,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: AppColors.darkBlue, fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: ImageIcon(
                              AssetImage("assets/icons/emailIcon.png",),
                              color: AppColors.darkBlue,
                            ),
                          ),
                          SizedBox(width: 8,),
                          Flexible(child: Text(info.email, overflow: TextOverflow.ellipsis, style: TextStyle(color: AppColors.darkBlue),)),
                        ],
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            "assets/icons/phoneIcon.svg",
                            width: 24,
                            height: 24,
                            colorFilter: ColorFilter.mode(
                              AppColors.darkBlue,
                              BlendMode.srcIn,
                            ),
                          ),
                          SizedBox(width: 8,),
                          Flexible(child: Text(info.phone, overflow: TextOverflow.ellipsis, style: TextStyle(color: AppColors.darkBlue),)),
                        ],
                      ),
                      FilledButton(
                        onPressed: () {
                          deleteContact(id);
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.red,
                          foregroundColor: AppColors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 8,
                          children: [
                            SizedBox(
                              width: 24,
                              height: 24,
                              child: ImageIcon(
                                AssetImage("assets/icons/trashIcon.png"),
                              ),
                            ),
                            Text("Delete", style: TextStyle()),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

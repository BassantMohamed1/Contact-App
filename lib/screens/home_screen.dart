import 'package:contact/screens/bottom_nav_bar_screen.dart';
import 'package:contact/utils/app_colors.dart';
import 'package:contact/utils/app_fonts.dart';
import 'package:contact/widgets/contact_card.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "home";
  static int idCounter = 0;

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ContactCard> contacts = [];

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.darkBlue,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: SizedBox(
          width: size.width * 0.3,
          child: Image.asset(
            "assets/images/bold_logo.png",
            fit: BoxFit.contain,
          ),
        ),
      ),
      body: contacts.isEmpty
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Lottie.asset("assets/animation/empty_list.json"),
                Text(
                  "There is No Contacts Added Here",
                  textAlign: TextAlign.center,
                  style: AppFonts.titleLarge(),
                ),
                SizedBox(height: 100),
              ],
            )
          : SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: GridView.builder(
                padding: EdgeInsets.all(16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 177 / 286,
                ),
                itemCount: contacts.length,
                itemBuilder: (context, index) => contacts[index],
              ),
            ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        spacing: 16,
        children: [
          (contacts.isNotEmpty)
              ? FloatingActionButton(
                  onPressed: () {
                    contacts.clear();
                    setState(() {});
                  },
                  backgroundColor: AppColors.red,
                  elevation: 2,
                  child: ImageIcon(
                    AssetImage("assets/icons/trashIcon.png"),
                    color: AppColors.white,
                  ),
                )
              : SizedBox(),
          (contacts.length < 6)
              ? FloatingActionButton(
                  onPressed: () async {
                    final info = await Navigator.of(context).push(
                      PageRouteBuilder(
                        opaque: false,
                        pageBuilder: (_, __, ___) => const BottomNavBarScreen(),
                      ),
                    );
                    contacts.add(
                      ContactCard(
                        info: info,
                        id: ++HomeScreen.idCounter,
                        deleteContact: deleteContact,
                      ),
                    );
                    setState(() {});
                  },
                  backgroundColor: AppColors.gold,
                  foregroundColor: AppColors.darkBlue,
                  elevation: 2,
                  child: Icon(Icons.add, size: 28),
                )
              : SizedBox(),
        ],
      ),
    );
  }

  void deleteContact(int removedId) {
    contacts.removeWhere((contact) => contact.id == removedId);
    setState(() {});
  }
}

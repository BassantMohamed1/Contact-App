import 'package:contact/screens/bottom_nav_bar_screen.dart';
import 'package:contact/screens/home_screen.dart';
import 'package:contact/screens/splash_screen.dart';
import 'package:flutter/material.dart';

void main () {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        SplashScreen.routeName : (context) => SplashScreen(),
        HomeScreen.routeName : (context) => HomeScreen(),
        BottomNavBarScreen.routeName : (context) => BottomNavBarScreen(),
      },
      initialRoute: SplashScreen.routeName,
    );
  }
}

//move Photo to gallery
//& "D:\Android_Studio\platform-tools\adb.exe" shell mv /sdcard/Download/profile_pic.png /sdcard/Pictures/
//& "D:\Android_Studio\platform-tools\adb.exe" shell mv /sdcard/Download/profile_pic2.jpg /sdcard/Pictures/
//& "D:\Android_Studio\platform-tools\adb.exe" shell mv /sdcard/Download/profile_pic3.jpg /sdcard/Pictures/
//& "D:\Android_Studio\platform-tools\adb.exe" shell mv /sdcard/Download/profile_pic4.jpg /sdcard/Pictures/
//& "D:\Android_Studio\platform-tools\adb.exe" shell mv /sdcard/Download/profile_pic5.jpg /sdcard/Pictures/

//refresh gallery
//& "D:\Android_Studio\platform-tools\adb.exe" shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file:///sdcard/Pictures/profile_pic.png
//& "D:\Android_Studio\platform-tools\adb.exe" shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file:///sdcard/Pictures/profile_pic2.jpg
//& "D:\Android_Studio\platform-tools\adb.exe" shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file:///sdcard/Pictures/profile_pic3.jpg
//& "D:\Android_Studio\platform-tools\adb.exe" shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file:///sdcard/Pictures/profile_pic4.jpg
//& "D:\Android_Studio\platform-tools\adb.exe" shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file:///sdcard/Pictures/profile_pic5.jpg




// ignore_for_file: file_names, library_private_types_in_public_api, avoid_print

import 'dart:async';
import 'package:cryptoandcoapp/New_Modules/Basic_Modules/login.dart';
import 'package:cryptoandcoapp/New_Modules/Basic_Modules/register.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/AlertBox/customLogoutAlertBox.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Images/all_images.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/New_Modules/Home_Pages/dashboard_view.dart';
import 'package:cryptoandcoapp/New_Modules/before_login/trade_before_login.dart';
import 'package:cryptoandcoapp/New_Modules/before_login/market.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/live_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cryptoandcoapp/screens/support_screen.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_display_page.dart';

class HomeBeforeLogin extends StatefulWidget {
  const HomeBeforeLogin({super.key});

  @override
  _HomeBeforeLoginState createState() => _HomeBeforeLoginState();
}

class _HomeBeforeLoginState extends State<HomeBeforeLogin> {
  final GlobalKey<ScaffoldState> homeBeforeLoginKey =
      GlobalKey<ScaffoldState>();

  ApiUtils api = ApiUtils();
  late List<Marketlist> liveDataVal;
  String header = "loc_d";
  bool unSelected = true;

  String userName = "User";
  String email = "email";
  String picture = "", tradepair = '';
  bool status = false;
  String currentPair = 'BTC';
  String coinimage = '';

  @override
  void initState() {
    Future.delayed(Duration.zero).whenComplete(() {
      getPair().then((value) => tradepair = value);
      changeTabIndex(0);
      getLiveData();
      getUserDetails();
    });
    super.initState();
  }

  Future<String> getPair() async {
    print('HOME_PAIR====>$tradepair');
    return tradepair;
  }

  getUserDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('username') ?? 'User';
      email = prefs.getString('mail') ?? 'email';
      picture = prefs.getString("profileimage") ?? '';
      print("Profile$picture");
      if ((prefs.getString('usermode') ?? '').toString() == "0") {
        status = true;
      } else {
        status = false;
      }
    });
  }

  getLiveData() {
    api.fetchLiveData().then((Live res) {
      setState(() {
        liveDataVal = res.response ?? [];
      });
    }).catchError((Object error) => print(error.toString()));
  }

  void changePage(
      int index, String pair, bool isBuy, String image, bool isTheme) {
    setState(() {
      index = index;
      isBuy = isBuy;
      currentPair = pair;
      coinimage = image;
      isTheme = isTheme;
    });
  }

  int index = 0;
  bool isBuy = true;

  List<Widget> inactiveIcons(BuildContext context) {
    // Set color based on theme
    return [
      SvgPicture.asset(
        AppBottomInActiveIcons.dashboardInactive,
      ),
      SvgPicture.asset(
        AppBottomInActiveIcons.tradeInactive,
      ),
      SvgPicture.asset(
        AppBottomInActiveIcons.marketInactive,
      ),
      SvgPicture.asset(
        AppBottomInActiveIcons.icoInactive,
      ),
      SvgPicture.asset(
        AppBottomInActiveIcons.walletInactive,
      ),
    ];
  }

  ///This is the List of Active Icons you can change the Icon here
  List<Widget> activeIcons = [
    SvgPicture.asset(
      AppBottomActiveIcons.dashboardActive,
    ),
    SvgPicture.asset(AppBottomActiveIcons.tradeActive),
    SvgPicture.asset(AppBottomActiveIcons.marketActive),
    SvgPicture.asset(AppBottomActiveIcons.icoActive),
    SvgPicture.asset(AppBottomActiveIcons.walletActive),
  ];

  ///This is the Function to Change the TabBar Index
  changeTabIndex(int index) {
    setState(() {
      index = index;
    });
  }

  List<Widget> screens = [];

  List<String> screenNames = [
    'Home',
    'Trade',
    'Market List',
    'Wallet',
    'ICO',
  ];

  @override
  Widget build(BuildContext context) {
    screens = [
      BothDashboardView(
        changePage: changePage,
        login: true,
      ),
      TradeViewBeforeLogin(
        tap: false,
        changePage: changePage,
      ),
      MarketViewBeforeLoginState(changePage: changePage),
      const LoginDisplayPage(),
      const LoginDisplayPage(),
    ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          logOutAlertBoxBeforeLogin(context);
        }
      },
      child: Scaffold(
        backgroundColor: AppAllColours.backgroundColor,
        key: homeBeforeLoginKey,
        appBar: AppBar(
          elevation: 0,
          leading: IconButton(
              onPressed: () {
                logOutAlertBoxBeforeLogin(context);
              },
              icon: SvgPicture.asset(
                AppBeforeLoginImages.backIcon,
                height: 22.sp,
              )),
          title: Center(
            child: CustomText(
              label: screenNames[index],
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
              fontColour: AppAllColours.text,
            ),
          ),
          actions: [
            IconButton(
                onPressed: () {
                  homeBeforeLoginKey.currentState?.openDrawer();
                },
                icon: SvgPicture.asset(
                  AppBeforeLoginImages.menuIcon,
                  height: 20.sp,
                )),
          ],
          backgroundColor: AppAllColours.backgroundColor,
        ),
        drawer: drawer(),
        body: screens[index],
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(5.sp),
          child: Stack(
            children: [
              Container(
                height: 6.5.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                  color: AppAllColours.blackLine,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                    top: 5.sp, left: 5.sp, right: 5.sp, bottom: 0.sp),
                child: Container(
                  height: 6.5.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                    color: AppAllColours.backgroundColor,
                  ),
                  child: BottomNavigationBar(
                    type: BottomNavigationBarType.fixed,
                    elevation: 0,
                    backgroundColor: Colors.transparent,
                    currentIndex: index,
                    showSelectedLabels: true,
                    showUnselectedLabels: false,
                    iconSize: 15.sp,
                    selectedItemColor: AppAllColours.blackLine,
                    onTap: (value) {
                      setState(() {
                        index = value;
                      });
                    },
                    items: [
                      BottomNavigationBarItem(
                        icon: SizedBox(
                          height: 18.sp,
                          child: index == 0
                              ? activeIcons[0]
                              : inactiveIcons(context)[0],
                        ),
                        label: '',
                      ),
                      BottomNavigationBarItem(
                        icon: SizedBox(
                          height: 18.sp,
                          child: index == 1
                              ? activeIcons[1]
                              : inactiveIcons(context)[1],
                        ),
                        label: '',
                      ),
                      BottomNavigationBarItem(
                        icon: SizedBox(
                          height: 18.sp,
                          child: index == 2
                              ? activeIcons[2]
                              : inactiveIcons(context)[2],
                        ),
                        label: '',
                      ),
                      BottomNavigationBarItem(
                        icon: SizedBox(
                          height: 18.sp,
                          child: index == 3
                              ? activeIcons[3]
                              : inactiveIcons(context)[3],
                        ),
                        label: '',
                      ),
                      BottomNavigationBarItem(
                        icon: SizedBox(
                          height: 18.sp,
                          child: index == 4
                              ? activeIcons[4]
                              : inactiveIcons(context)[4],
                        ),
                        label: '',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //This is the drawer widget
  drawer() {
    return Drawer(
      backgroundColor: AppAllColours.backgroundColor,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(15.sp),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 25.sp,
                      ),
                      Align(
                        alignment: Alignment.topLeft,
                        child: CustomText(
                          label: "Welcome to \nCrypto & Co",
                          fontWeight: FontWeight.w600,
                          fontSize: 20.sp,
                          fontColour: AppAllColours.text,
                        ),
                      ),
                      SizedBox(
                        height: 15.sp,
                      ),
                      CustomText(
                        label:
                            "Enjoy the better way on trade just\n on your  phone",
                        fontWeight: FontWeight.w400,
                        fontSize: 15.5.sp,
                        fontColour: AppAllColours.hintText,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.sp,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomSmallSizeButton(
                        color: AppAllColours.buttonBg,
                        label: "Sign In",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Login(),
                            ),
                          );
                        },
                      ),
                      SizedBox(
                        width: 20.sp,
                      ),
                      CustomSmallSizeButton(
                        color: AppAllColours.buttonBg,
                        label: "Sign Up",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Register(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 5.sp, bottom: 5.sp),
              height: 5.sp,
              color: AppAllColours.blackLine,
            ),
            Padding(
              padding: EdgeInsets.only(
                  left: 20.sp, right: 20.sp, top: 20.sp, bottom: 10.sp),
              child: Column(
                children: [
                  buildMenuItem(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeBeforeLogin(),
                        ),
                      );
                    },
                    context: context,
                    index: 0,
                    icon: AppBeforeLoginImages.dashboardSideMenu,
                    label: 'Home',
                  ),
                  SizedBox(
                    height: 20.sp,
                  ),
                  buildMenuItem(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SupportScreen(),
                        ),
                      );
                    },
                    context: context,
                    index: 1,
                    icon: AppBeforeLoginImages.supportSideMenu,
                    label: 'Support',
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget buildMenuItem({
    required BuildContext context,
    required void Function() onTap,
    required int index,
    required String icon,
    required String label,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          SvgPicture.asset(
            icon,
            width: 4.w,
            height: 4.h,
          ),
          SizedBox(width: 15.sp),
          CustomText(
            label: label,
            fontColour: AppAllColours.text,
            fontSize: 18.sp,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}

class MenuItem {
  String label;
  String icon;
  Color color;
  int index;

  MenuItem(this.label, this.icon, this.color, this.index);
}

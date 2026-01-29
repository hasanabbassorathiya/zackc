// ignore_for_file: must_be_immutable, avoid_print, unused_field, empty_catches, non_constant_identifier_names, prefer_typing_uninitialized_variables

import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/AlertBox/custom_alert_box.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Images/all_images.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:flutter_svg/svg.dart';
import 'package:cryptoandcoapp/api/model/country_list_model.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/api/model/profile_model.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import '../custom/custom_switch.dart';
import '../custom/customappbar.dart';

class ProfileDetail extends StatelessWidget {
  const ProfileDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
        child: const Scaffold(body: ProfilePage()),
      ),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  createState() => ProfileState();
}

class ProfileState extends State<ProfilePage> {
  bool loading = false;
  bool countryListVisibility = false;
  TextEditingController userNameText = TextEditingController();
  TextEditingController fullNameText = TextEditingController();
  TextEditingController phoneNumberText = TextEditingController();
  TextEditingController addressText = TextEditingController();
  TextEditingController countryText = TextEditingController();
  TextEditingController editingControllerCountry = TextEditingController();
  bool enableDetails = true;
  late FocusNode userNameNode;
  late FocusNode fullNameNode;
  late FocusNode phoneNumberNode;
  late FocusNode addressNode;
  late FocusNode countryNode;

  final _searchView = TextEditingController();
  List<CountryListResponse> _searchResult = [];
  List<CountryListResponse> countryListValues = [];
  bool _validateuserName = false;
  bool _validatephoneNumber = false;
  bool _validateaddress = false;
  String countryName = '';
  String countryId = '';

  File? _imageFile;
  ApiUtils api = ApiUtils();
  String profileImage = '';
  String country = 'Select Country';

  String countryID = '';
  ProfileDetailsResponse? userDetailValues;
  String userName = "User";
  String email = "email";
  String picture = "";

  @override
  void initState() {
    Future.delayed(Duration.zero).whenComplete(() {
      loading = true;
      getCountryListApi();
      storeAndShowDetails();
      getUserDetails();
      userNameNode = FocusNode();
      fullNameNode = FocusNode();
      phoneNumberNode = FocusNode();
      addressNode = FocusNode();
      countryNode = FocusNode();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppAllColours.backgroundColor,
      appBar: customAppbar('Profile', context),
      body: Stack(
        children: <Widget>[
          AbsorbPointer(
            absorbing: loading,
            child: Opacity(
              opacity: loading ? 0.9 : 1.0,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.all(15.sp),
                  child: profileUi(),
                ),
              ),
            ),
          ),
          CustomLoader(isloading: loading)
        ],
      ),
    );
  }

  Widget profileUi() {
    return Form(
      child: Column(
        children: <Widget>[
          Stack(
            children: [
               // Background Gradient Mesh (Subtle)
              Positioned(
                top: -10.h,
                left: -10.w,
                child: Container(
                  height: 40.h,
                  width: 40.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppAllColours.buttonBg.withOpacity(0.1),
                    boxShadow: [
                      BoxShadow(
                        color: AppAllColours.buttonBg.withOpacity(0.1),
                        blurRadius: 100,
                        spreadRadius: 50,
                      )
                    ]
                  )
                ),
              ),
              Center(
                child: Column(
                  children: [
                    SizedBox(height: 5.h), // Spacing for AppBar
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        height: 14.h,
                        width: 14.h, // Make it a perfect circle
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppAllColours.buttonBg.withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: 2,
                            )
                          ]
                        ),
                        child: GestureDetector(
                          child: profileImageWidget(),
                          onTap: () {
                            setState(() {
                              print('TAP');
                              customAlertBox(
                                context,
                                "Select action",
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    CustomSmallSizeButton(
                                      width: 30.w,
                                      label: "Gallery",
                                      onTap: () {
                                        captureImage(ImageSource.gallery);
                                      },
                                    ),
                                    CustomSmallSizeButton(
                                      width: 30.w,
                                      label: "Camera",
                                      onTap: () {
                                        print(
                                            "Camera ===>${ImageSource.camera}");
                                        captureImage(
                                          ImageSource.camera,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                20.h,
                              );
                            });
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 10.sp),
                    CustomText(
                      label: userName ?? "Username",
                      fontWeight: FontWeight.w800,
                      fontSize: 17.sp,
                      fontColour: AppAllColours.text,
                    ),
                    SizedBox(height: 10.sp),
                    CustomText(
                      label: email ?? "email",
                      fontWeight: FontWeight.w800,
                      fontSize: 15.5.sp,
                      fontColour: AppAllColours.text,
                    )
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            height: 15.sp,
          ),
          Column(
            children: [
              Container(
                padding: EdgeInsets.all(15.sp),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(20.sp)),
                  gradient: AppAllColours.darkCardGradient, // Dark gradient
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                  border: Border.all(color: AppAllColours.containerLight.withOpacity(0.5), width: 1),
                ),
                child: Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          label: "User Name",
                          fontWeight: FontWeight.w600, // Slightly lighter weight
                          fontSize: 15.sp,
                          fontColour: AppAllColours.hintText, // Hint text color for labels
                        ),
                        SizedBox(
                          height: 10.sp,
                        ),
                        TextFormField(
                          controller: userNameText,
                          focusNode: userNameNode,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15.sp,
                            color: AppAllColours.text,
                          ),
                          cursorColor: AppAllColours.buttonBg, // Match brand color
                          keyboardType: TextInputType.text,
                          onChanged: (text) {
                            setState(() {
                              text.isEmpty
                                  ? _validateuserName = true
                                  : _validateuserName = false;
                            });
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Name Field is Required';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                              filled: true,
                              fillColor: AppAllColours.backgroundColor, // Darker input background
                              hintText: "Enter Your Name",
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 14.5.sp,
                                color: AppAllColours.hintText.withOpacity(0.5),
                              ),
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12.sp)),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12.sp)),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12.sp)),
                                borderSide: const BorderSide(color: AppAllColours.buttonBg, width: 1),
                              ),
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 15.sp, vertical: 15.sp)),
                        ),
                      ],
                    ),
                    SizedBox(height: 15.sp), // Spacing instead of Divider
                    // Divider(
                    //   color: AppAllColours.blackLine,
                    //   thickness: 2.sp,
                    // ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          label: "Full Name",
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                          fontColour: AppAllColours.hintText,
                        ),
                        SizedBox(
                          height: 10.sp,
                        ),
                        TextFormField(
                          controller: fullNameText,
                          focusNode: fullNameNode,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15.sp,
                            color: AppAllColours.text,
                          ),
                          cursorColor: AppAllColours.buttonBg,
                          keyboardType: TextInputType.text,
                          onChanged: (text) {
                            setState(() {
                              text.isEmpty
                                  ? _validateuserName = true
                                  : _validateuserName = false;
                            });
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Name Field is Required';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                              filled: true,
                              fillColor: AppAllColours.backgroundColor,
                              hintText: "Enter Your Name",
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 14.5.sp,
                                color: AppAllColours.hintText.withOpacity(0.5),
                              ),
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12.sp)),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12.sp)),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12.sp)),
                                borderSide: const BorderSide(color: AppAllColours.buttonBg, width: 1),
                              ),
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 15.sp, vertical: 15.sp)),
                        ),
                      ],
                    ),
                    SizedBox(height: 15.sp),
                    // Divider(
                    //   color: AppAllColours.blackLine,
                    //   thickness: 2.sp,
                    // ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          label: "Phone Number",
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                          fontColour: AppAllColours.hintText,
                        ),
                        SizedBox(
                          height: 10.sp,
                        ),
                        TextFormField(
                          controller: phoneNumberText,
                          focusNode: phoneNumberNode,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15.sp,
                            color: AppAllColours.text,
                          ),
                          cursorColor: AppAllColours.buttonBg,
                          keyboardType: TextInputType.number,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          onChanged: (text) {
                            setState(() {
                              text.isEmpty
                                  ? _validatephoneNumber = true
                                  : _validatephoneNumber = false;
                            });
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Mobile Number Field is Required';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                              filled: true,
                              fillColor: AppAllColours.backgroundColor,
                              hintText: "Enter Your Mobile Number",
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 14.5.sp,
                                color: AppAllColours.hintText.withOpacity(0.5),
                              ),
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12.sp)),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12.sp)),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12.sp)),
                                borderSide: const BorderSide(color: AppAllColours.buttonBg, width: 1),
                              ),
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 15.sp, vertical: 15.sp)),
                        ),
                      ],
                    ),
                    SizedBox(height: 15.sp),
                    // Divider(
                    //   color: AppAllColours.blackLine,
                    //   thickness: 2.sp,
                    // ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          label: 'Country',
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                          fontColour: AppAllColours.hintText,
                        ),
                        SizedBox(
                          height: 10.sp,
                        ),
                        GestureDetector(
                          onTap: () {
                            if (enableDetails) {
                              _searchView.clear();
                              _searchResult = [];
                              print("Country");
                              showCountryList();
                            }
                          },
                          child: AbsorbPointer(
                            child: TextFormField(
                              enabled: enableDetails,
                              enableInteractiveSelection: true,
                              textInputAction: TextInputAction.done,
                              controller: editingControllerCountry,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 15.sp,
                                color: AppAllColours.text,
                              ),
                              cursorColor: AppAllColours.buttonBg,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please select your country';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                  filled: true,
                                  fillColor: AppAllColours.backgroundColor,
                                  hintText: "Select The Country",
                                  hintStyle: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14.5.sp,
                                    color: AppAllColours.hintText.withOpacity(0.5),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(12.sp)),
                                    borderSide: BorderSide.none,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(12.sp)),
                                    borderSide: BorderSide.none,
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(12.sp)),
                                    borderSide: const BorderSide(color: AppAllColours.buttonBg, width: 1),
                                  ),
                                  isDense: true,
                                  contentPadding: EdgeInsets.symmetric(
                                      horizontal: 15.sp, vertical: 15.sp)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20.sp,
              ),
              CustomLargeSizeButton(
                label: "Submit",
                onTap: () {
                  setState(() {
                    loading = true;
                    updateUserDetails();
                    if (userNameText.text.isEmpty) {
                      FocusScope.of(context).requestFocus(userNameNode);
                      userNameText.text.isEmpty
                          ? _validateuserName = true
                          : _validateuserName = false;
                    } else if (phoneNumberText.text.isEmpty) {
                      FocusScope.of(context).requestFocus(phoneNumberNode);
                      phoneNumberText.text.isEmpty
                          ? _validatephoneNumber = true
                          : _validatephoneNumber = false;
                    } else if (addressText.text.isEmpty) {
                      FocusScope.of(context).requestFocus(addressNode);
                      addressText.text.isEmpty
                          ? _validateaddress = true
                          : _validateaddress = false;
                    } else {
                      if (countryID == '') {
                        customErrorDialog("Country Required", context);
                      }
                    }
                  });
                },
                width: 100.w,
              ),
            ],
          ),
        ],
      ),
    );
  }

  storeAndShowDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('username') ?? '';
      email = prefs.getString('mail') ?? '';
      picture = prefs.getString("profileimage") ?? '';
      print("Profile$picture");
    });
  }

  Future captureImage(
    ImageSource captureMode,
  ) async {
    Navigator.of(context, rootNavigator: true).pop('dialog');
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: captureMode);
      if (pickedFile != null) {
        setState(() {
          _imageFile = File(pickedFile.path);
          loading = true;
          print("API Camera===>$_imageFile");
          doImageUpdateApi(_imageFile!);
        });
      }
    } catch (e) {}
  }

  Widget profileImageWidget() {
    if (profileImage != '' && profileImage != 'null') {
      return Container(
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppAllColours.blackLine, width: 3.sp),
              image: DecorationImage(
                  fit: BoxFit.fitHeight, image: NetworkImage(profileImage))));
    } else {
      return Container(
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppAllColours.blackLine, width: 3.sp),
            image: const DecorationImage(
                fit: BoxFit.fill, image: AssetImage('assets/menu/user.png'))),
      );
    }
  }

  showCountryList() {
    return showDialog(
      barrierDismissible: true,
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(15.sp)),
            ),
            insetPadding: EdgeInsets.symmetric(horizontal: 20.sp),
            child: Container(
              height: 80.h, // Define a specific height for the container
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.sp),
                color: AppAllColours.backgroundColor,
              ),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(12.sp),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: CustomText(
                              label: "Select Country",
                              fontWeight: FontWeight.w600,
                              fontSize: 16.sp,
                              fontColour: AppAllColours.text,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: SvgPicture.asset(
                              AppBeforeLoginImages.closeIcon,
                            ),
                          )
                        ],
                      ),
                    ),
                    Divider(
                      color: AppAllColours.blackLine,
                      thickness: 2.sp,
                    ),
                    Padding(
                      padding: EdgeInsets.all(15.sp),
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _searchView,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15.sp,
                              color: AppAllColours.text,
                            ),
                            cursorColor: AppAllColours.blackLine,
                            textInputAction: TextInputAction.done,
                            onChanged: (text) {
                              setState(() {
                                filterSearchResults();
                              });
                            },
                            decoration: InputDecoration(
                                filled: true,
                                fillColor: AppAllColours.container,
                                hintText: "Search",
                                hintStyle: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14.5.sp,
                                  color: AppAllColours.hintText,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10.sp)),
                                  borderSide: BorderSide.none,
                                ),
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 15.sp, vertical: 15.sp)),
                          ),
                          SizedBox(
                            height: 15.sp,
                          ),
                          SizedBox(
                            height: 80.h,
                            child: countryList(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  filterSearchResults() {
    String value = _searchView.text;
    print(value);
    _searchResult.clear();
    CountryListResponse item;
    for (int i = 0; i < countryListValues.length; i++) {
      item = countryListValues[i];
      if ((countryListValues[i].name ?? '').toLowerCase().contains(value.toLowerCase())) {
        setState(() {
          _searchResult.add(item);
        });
      }
    }
  }

  Widget countryList() {
    return _searchResult.isNotEmpty
        ? ListView.builder(
            itemCount: _searchResult.length,
            itemBuilder: (context, i) {
              return ListTile(
                title: CustomText(
                  label: _searchResult[i].name ?? '',
                  fontWeight: FontWeight.w500,
                  fontSize: 15.5.sp,
                  fontColour: AppAllColours.text,
                ),
                onTap: () {
                  setState(() {
                    country = _searchResult[i].name.toString();
                    countryID = _searchResult[i].id.toString();
                    editingControllerCountry =
                        TextEditingController(text: country);
                  });
                  Navigator.pop(context);
                },
              );
            },
          )
        : ListView.builder(
            shrinkWrap: true,
            itemCount:
                countryListValues.isNotEmpty ? countryListValues.length : 0,
            itemBuilder: (context, index) {
              return ListTile(
                title: CustomText(
                  label: countryListValues[index].name ?? '',
                  fontWeight: FontWeight.w500,
                  fontSize: 15.5.sp,
                  fontColour: AppAllColours.text,
                ),
                onTap: () {
                  setState(() {
                    country = countryListValues[index].name.toString();
                    countryID = countryListValues[index].id.toString();
                    editingControllerCountry =
                        TextEditingController(text: country);
                  });
                  Navigator.pop(context);
                },
              );
            },
          );
  }

  getUserDetails() {
    api.getProfileDetails().then((ProfileDetails res) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      setState(() {
        print("CTRY :::: ${res.toString()}");
        loading = false;
        if (res.status == true && res.message != null) {
          userDetailValues = res.message!;
          final udv = userDetailValues!;
          print("CTRY :::: ${udv.countryName}");
          print("User Details = $userDetailValues");
          print("fullname>> ${udv.fullname}");
          print("fullname>> ${udv.countryName}");
          editingControllerCountry.text =
              udv.countryName.toString();
          if (udv.username.toString() != "null") {
            userNameText.text = udv.username.toString();
            fullNameText.text = udv.fullname.toString();
            prefs.setString('name', udv.username.toString());
          }
          if (udv.fullname.toString() != "null") {
            fullNameText.text = udv.fullname.toString();
          }
          if (udv.phone.toString() != "null") {
            phoneNumberText.text = udv.phone.toString();
          }
          if (udv.countryName.toString() != "null") {
            if (countryListValues.isNotEmpty) {
              for (int i = 0; i < countryListValues.length; i++) {
                if (countryListValues[i].id.toString() ==
                    udv.countryId.toString()) {
                  editingControllerCountry = TextEditingController(
                      text: countryListValues[i].name.toString());
                  country = countryListValues[i].name.toString();
                  countryId = countryListValues[i].id.toString();
                  countryID = countryListValues[i].id.toString();
                }
              }
            }
          } else {
            print("exit");
            countryId = '0';
            countryID = '0';
          }
          profileImage = udv.profileimg.toString();
          prefs.setString("profileimage", profileImage);
        } else {
          customErrorDialog(res.response ?? res.message?.toString() ?? 'Error', context);
        }
      });
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
    });
  }

  getCountryListApi() {
    api.fetchCountryList().then((CountryList res) {
      setState(() {
        if (res.status == true && res.response != null) {
          countryListValues = res.response!.toList();
          countryName = countryListValues.isNotEmpty ? (countryListValues[0].name ?? '').toString() : '';
          getUserDetails();
        }
      });
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
    });
  }

  updateUserDetails() {
    print(userNameText.text);
    api
        .updateProfileDetails(phoneNumberText.text, userNameText.text,
            countryID, fullNameText.text)
        .then((CommonResponse res) {
      setState(() {
        loading = false;
        if (res.status == true) {
          customSuccessDialog(res.message.toString(), () {
            Navigator.of(context).pop(true);
          }, context);
          setState(() {
            getCountryListApi();
          });
        } else {
          setState(() {
            loading = false;
            customErrorDialog(res.message.toString(), context);
          });
        }
      });
    }).catchError((e) {
      loading = false;
      customErrorDialog(e.toString(), context);
    });
  }

  doImageUpdateApi(File file) async {
    print(file.toString());
    api.doProfileImageUpdateApi(file).then((CommonResponse res) {
      setState(() {
        loading = false;
      });
      if (res.status == true) {
        customSuccessDialog(res.message.toString(), () {
          setState(() {
            loading = true;
            getUserDetails();
            Navigator.pop(context);
          });
        }, context);
      } else {
        setState(() {
          loading = false;
        });
        customErrorDialog(res.message.toString(), context);
      }
    }).catchError((Object error) => () {
          setState(() {
            loading = false;
          });
          print(error.toString());
        });
  }
}

class PhoneCountryData {
  final String? id, name, code;

  PhoneCountryData({this.id, this.name, this.code});
}

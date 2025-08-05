import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:khubaib_app/cores/helper/common_functions.dart';
import 'package:khubaib_app/cores/helper/constant.dart';
import 'package:khubaib_app/cores/helper/mySize.dart';
import 'package:khubaib_app/cores/helper/theme_helper.dart';
import 'package:khubaib_app/cores/widgets/custom_buttons.dart';
import 'package:khubaib_app/cores/widgets/custom_textfields.dart';
import 'package:khubaib_app/features/home/home_provider.dart';
import 'package:khubaib_app/features/home/search_map.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.grey5,
      body: SafeArea(
          child: SingleChildScrollView(
        child: Consumer(
          builder: (context, HomeProvider home, child) =>
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Column(children: [
              SizedBox(height: MySize.size10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [
                    GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const SearchMap()));
                        },
                        child: const CircleAvatar(
                          child: Icon(
                            Icons.location_on_sharp,
                            color: ThemeColors.mainColor,
                          ),
                        )),
                    SizedBox(width: MySize.size15),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            "Khubaib Foundation"
                                .text
                                .size(MySize.size19)
                                .color(ThemeColors.mainColor)
                                .textStyle(GoogleFonts.nunitoSans())
                                .fontWeight(FontWeight.w600)
                                .make(),
                            Icon(
                              Icons.keyboard_double_arrow_down,
                              color: ThemeColors.primaryColor,
                              size: MySize.size20,
                            )
                          ]),
                          SizedBox(
                              width: MySize.size210,
                              child: "I-10/3, street 8, plot no 112, Islamabad"
                                  .text
                                  .size(MySize.size12)
                                  .color(ThemeColors.secondaryColor)
                                  .textStyle(GoogleFonts.nunitoSans())
                                  .fontWeight(FontWeight.w600)
                                  .overflow(TextOverflow.ellipsis)
                                  .make())
                        ])
                  ]),
                  CircleAvatar(
                      radius: MySize.size30,
                      child: Padding(
                          padding: EdgeInsets.all(MySize.size10),
                          child: Image.asset(imgLogo))),
                ],
              ),
              SizedBox(height: MySize.size20),
              Column(children: [
                """Every act of kindness creates a ripple of hope."""
                    .text
                    .color(ThemeColors.whiteColor)
                    .size(MySize.size22)
                    .textStyle(GoogleFonts.nunitoSans())
                    .fontWeight(FontWeight.w600)
                    .make(),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      ElevatedButton(
                          onPressed: () {},
                          child: "Explore more!"
                              .text
                              .color(ThemeColors.mainColor)
                              .make()),
                      Image.asset(imgLogo, scale: 1.4),
                    ]),
              ])
                  .box
                  .padding(EdgeInsets.all(MySize.size20))
                  .withDecoration(BoxDecoration(
                      color: ThemeColors.mainColor,
                      borderRadius: BorderRadius.circular(MySize.size14)))
                  .make(),
            ])
                .box
                .padding(EdgeInsets.symmetric(
                    horizontal: MySize.size20, vertical: MySize.size10))
                .withDecoration(BoxDecoration(
                    color: ThemeColors.whiteColor,
                    borderRadius: BorderRadius.circular(MySize.size14)))
                .make(),
            SizedBox(height: MySize.size10),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    "Choose categoty to donate to :"
                        .text
                        .size(MySize.size20)
                        .color(ThemeColors.mainColor)
                        .textStyle(GoogleFonts.nunitoSans())
                        .fontWeight(FontWeight.w600)
                        .make(),
                  ],
                ),
                SizedBox(height: MySize.size20),
                SizedBox(
                  width: MySize.screenWidth,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                          home.categoriesStrings.length,
                          (index) => Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Row(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            home.updateActiveCategoryIndex(
                                                index);
                                            debugPrint(
                                                "Active Catergory Index = ${home.activeCategoryIndex}");
                                          },
                                          child: CircleAvatar(
                                              backgroundColor: index ==
                                                      home.activeCategoryIndex
                                                  ? null
                                                  : ThemeColors.grey5,
                                              radius: MySize.size32,
                                              child: Padding(
                                                  padding: EdgeInsets.all(
                                                      MySize.size15),
                                                  child:
                                                      home.iconsList[index])),
                                        ),
                                        SizedBox(
                                          width: MySize.size15,
                                        )
                                      ],
                                    ),
                                    home.categoriesStrings[index].text
                                        .textStyle(GoogleFonts.nunitoSans())
                                        .color(ThemeColors.mainColor)
                                        .size(MySize.size15)
                                        .fontWeight(FontWeight.w600)
                                        .make()
                                  ])),
                    ),
                  ),
                ),
              ],
            )
                .box
                .padding(EdgeInsets.symmetric(
                    horizontal: MySize.size20, vertical: MySize.size10))
                .withDecoration(BoxDecoration(
                    color: ThemeColors.whiteColor,
                    borderRadius: BorderRadius.circular(MySize.size14)))
                .make(),
            SizedBox(height: MySize.size10),
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: MySize.size25, vertical: MySize.size15),
              decoration: BoxDecoration(
                  color: ThemeColors.whiteColor,
                  borderRadius: BorderRadius.circular(MySize.size10)),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      "Donation Form"
                          .text
                          .size(MySize.size20)
                          .color(ThemeColors.whiteColor)
                          .textStyle(GoogleFonts.nunitoSans())
                          .fontWeight(FontWeight.w600)
                          .make(),
                    ],
                  ),
                  SizedBox(height: MySize.size10),
                  CustomTextField14(
                      prefixIcon: Image.asset(imgProfile),
                      hintText: AppLocalizations.of(context)!.fullName,
                      fillColor: ThemeColors.whiteColor,
                      textColor: ThemeColors.black,
                      hintTextColor: ThemeColors.black,
                      radius: MySize.size10,
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        return CommonFunctions.validateTextField(
                            value, context);
                      },
                      sufixIcon: Image.asset(imgLogo)),
                  SizedBox(height: MySize.size5),
                  CustomTextField14(
                      prefixIcon: Image.asset(imgEmail),
                      hintText: AppLocalizations.of(context)!.email,
                      fillColor: ThemeColors.whiteColor,
                      textColor: ThemeColors.black,
                      hintTextColor: ThemeColors.black,
                      radius: MySize.size10,
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        return CommonFunctions.validateTextField(
                            value, context);
                      },
                      sufixIcon: Image.asset(imgLogo)),
                  SizedBox(height: MySize.size5),
                  CustomTextField14(
                      prefixIcon: const Icon(Icons.phone_outlined,
                          size: 20, color: ThemeColors.grey1),
                      hintText: AppLocalizations.of(context)!.phoneNo,
                      fillColor: ThemeColors.whiteColor,
                      textColor: ThemeColors.black,
                      hintTextColor: ThemeColors.black,
                      radius: MySize.size10,
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        return CommonFunctions.validateTextField(
                            value, context);
                      },
                      sufixIcon: Image.asset(imgLogo)),
                  SizedBox(height: MySize.size5),
                  CustomTextField14(
                      prefixIcon: const Icon(Icons.monetization_on_outlined,
                          size: 24, color: ThemeColors.grey1),
                      hintText: AppLocalizations.of(context)!.totalAmount,
                      fillColor: ThemeColors.whiteColor,
                      textColor: ThemeColors.black,
                      hintTextColor: ThemeColors.black,
                      radius: MySize.size10,
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        return CommonFunctions.validateTextField(
                            value, context);
                      },
                      sufixIcon: Image.asset(imgLogo)),
                  SizedBox(height: MySize.size20),
                  CustomTextField14(
                      title: "Donation Purpose",
                      titleColor: ThemeColors.whiteColor,
                      prefixIcon: const Icon(Icons.content_paste_search_rounded,
                          size: 24, color: ThemeColors.grey1),
                      hintText: "none",
                      readOnly: true,
                      fillColor: ThemeColors.whiteColor,
                      textColor: ThemeColors.black,
                      hintTextColor: ThemeColors.black,
                      radius: MySize.size10,
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        return CommonFunctions.validateTextField(
                            value, context);
                      },
                      sufixIcon: Image.asset(imgLogo)),
                  SizedBox(height: MySize.size20),
                  CustomButton8(
                    text: "Donate Now!",
                    onPressed: () {},
                    backgroundColor: ThemeColors.secondaryColor,
                    textColor: ThemeColors.whiteColor,
                    radius: MySize.size10,
                  ),
                ],
              )
                  .box
                  .padding(EdgeInsets.symmetric(
                      horizontal: MySize.size20, vertical: MySize.size10))
                  .withDecoration(BoxDecoration(
                      color: ThemeColors.lightMainColor.withOpacity(1),
                      borderRadius: BorderRadius.circular(MySize.size14)))
                  .make(),
            ),
            SizedBox(height: MySize.size10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                "Ways to Donate"
                    .text
                    .size(MySize.size20)
                    .color(ThemeColors.mainColor)
                    .textStyle(GoogleFonts.interTight())
                    .fontWeight(FontWeight.w600)
                    .make(),
                SizedBox(height: MySize.size5),
                """You can donate to khubaib foundation by using any of the following method."""
                    .text
                    .size(MySize.size14)
                    .color(ThemeColors.grey2)
                    .textStyle(GoogleFonts.interTight())
                    .fontWeight(FontWeight.w600)
                    .make(),
                SizedBox(height: MySize.size10),
                Column(
                    children: List.generate(
                        7,
                        (index) => Column(
                              children: [
                                Container(
                                    padding: EdgeInsets.all(MySize.size20),
                                    decoration: BoxDecoration(
                                        color: ThemeColors.mainColor,
                                        borderRadius: index % 3 == 1
                                            ? BorderRadius.only(
                                                topLeft: Radius.circular(
                                                    MySize.size200),
                                                topRight: Radius.circular(
                                                    MySize.size200),
                                                bottomRight: Radius.circular(
                                                    MySize.size200),
                                                bottomLeft: Radius.circular(
                                                    MySize.size200),
                                              )
                                            : index % 3 == 2
                                                ? BorderRadius.only(
                                                    topLeft: Radius.circular(
                                                        MySize.size200),
                                                    bottomLeft: Radius.circular(
                                                        MySize.size200),
                                                    bottomRight:
                                                        Radius.circular(
                                                            MySize.size200),
                                                  )
                                                : BorderRadius.only(
                                                    topLeft: Radius.circular(
                                                        MySize.size200),
                                                    topRight: Radius.circular(
                                                        MySize.size200),
                                                    bottomRight:
                                                        Radius.circular(
                                                            MySize.size200),
                                                  )),
                                    child: Row(children: [
                                      const Column(
                                        children: [
                                          Icon(
                                            Icons.account_balance_rounded,
                                            color: ThemeColors.whiteColor,
                                            size: 40,
                                          )
                                        ],
                                      ),
                                      SizedBox(width: MySize.size10),
                                      SizedBox(
                                          width: MySize.screenWidth / 1.55,
                                          child: Column(children: [
                                            Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  """1. Official Account Bank Transfer. """
                                                      .text
                                                      .size(MySize.size17)
                                                      .color(ThemeColors
                                                          .whiteColor)
                                                      .textStyle(GoogleFonts
                                                          .nunitoSans())
                                                      .fontWeight(
                                                          FontWeight.w600)
                                                      .make(),
                                                  """Support us by transferring your donation directly to our official bank account. This method is secure, straightforward, and suitable for larger contributions.
                                          """
                                                      .text
                                                      .size(MySize.size12)
                                                      .color(ThemeColors
                                                          .whiteColor)
                                                      .textStyle(GoogleFonts
                                                          .nunitoSans())
                                                      .fontWeight(
                                                          FontWeight.w300)
                                                      .make(),
                                                ])
                                          ]))
                                    ])),
                                SizedBox(height: MySize.size10),
                              ],
                            ))),
                SizedBox(width: MySize.size10),
              ],
            )
                .box
                .padding(EdgeInsets.symmetric(
                    horizontal: MySize.size20, vertical: MySize.size10))
                .withDecoration(BoxDecoration(
                    color: ThemeColors.whiteColor.withOpacity(1),
                    borderRadius: BorderRadius.circular(MySize.size14)))
                .make(),
          ]),
        ),
      )),
    );
  }
}

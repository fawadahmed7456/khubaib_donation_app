import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:khubaib_app/cores/helper/constant.dart';
import 'package:khubaib_app/cores/helper/mySize.dart';
import 'package:khubaib_app/cores/helper/theme_helper.dart';
import 'package:khubaib_app/features/cases/models/case_model.dart';
import 'package:velocity_x/velocity_x.dart';

class ProjectCard extends StatelessWidget {
  final Case caseObject;

  const ProjectCard({super.key, required this.caseObject});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: MySize.size2, vertical: MySize.size10),
      decoration: BoxDecoration(
        color: ThemeColors.whiteColor,
        borderRadius: BorderRadius.circular(MySize.size10),
        boxShadow: [
          BoxShadow(
            color: ThemeColors.black.withOpacity(0.04),
            offset: const Offset(0, 2),
            spreadRadius: 4,
            blurRadius: 10,
          )
        ],
      ),
      child: Column(
        children: [
          // Case image (replace with your logic for image path)
          Container(
            width: MySize.screenWidth,
            height: MySize.size140,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(MySize.size10),
                color: ThemeColors.primaryColor.withOpacity(0.05),
                image: const DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(imgKCR), // Assuming local image path
                )),
          ),
          SizedBox(height: MySize.size14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Case title
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Row(
                  children: [
                    "Project ID:  "
                        .text
                        .size(MySize.size8)
                        .color(ThemeColors.textGrey)
                        .fontWeight(FontWeight.w800)
                        .textStyle(GoogleFonts.openSans())
                        .make(),
                    caseObject.caseId.text
                        .size(MySize.size8)
                        .color(ThemeColors.textGrey)
                        .fontWeight(FontWeight.w400)
                        .textStyle(GoogleFonts.openSans())
                        .make(),
                  ],
                ),
                Row(
                  children: [
                    caseObject.caseStatus == "Pending"
                        ? SvgPicture.asset(
                            icClock,
                            color: ThemeColors.mainColor,
                            width: 15,
                            height: 15,
                          )
                        : caseObject.caseStatus == "Reviewed"
                            ? SvgPicture.asset(
                                icBell,
                                color: ThemeColors.secondaryColor,
                                width: 15,
                                height: 15,
                              )
                            : SvgPicture.asset(
                                icCheckCircle,
                                color: ThemeColors.bluePrimary,
                                width: 15,
                                height: 15,
                              ),
                    caseObject.caseStatus == "Pending"
                        ? "  Donation call "
                            .text
                            .size(MySize.size12)
                            .color(ThemeColors.textGrey)
                            .fontWeight(FontWeight.w600)
                            .textStyle(GoogleFonts.openSans())
                            .make()
                        : caseObject.caseStatus == "Reviewed"
                            ? " ${AppLocalizations.of(context)!.reviewed} "
                                .text
                                .size(MySize.size8)
                                .color(ThemeColors.yellow)
                                .fontWeight(FontWeight.w400)
                                .textStyle(GoogleFonts.openSans())
                                .make()
                            : " Khubaib Projects "
                                .text
                                .size(MySize.size8)
                                .color(ThemeColors.bluePrimary)
                                .fontWeight(FontWeight.w400)
                                .textStyle(GoogleFonts.openSans())
                                .make(),
                  ],
                )
              ]),
              SizedBox(height: MySize.size2),
              Row(children: [
                SizedBox(
                  width: MySize.size200,
                  child: caseObject.title.text
                      .size(MySize.size16)
                      .color(ThemeColors.mainColor)
                      .fontWeight(FontWeight.w600)
                      .textStyle(GoogleFonts.openSans())
                      .overflow(TextOverflow.ellipsis)
                      .make(),
                ),
              ]),
              SizedBox(height: MySize.size2),
              Row(children: [
                "${AppLocalizations.of(context)!.category}: "
                    .text
                    .size(MySize.size10)
                    .color(ThemeColors.textGrey)
                    .fontWeight(FontWeight.w600)
                    .textStyle(GoogleFonts.poppins())
                    .make(),
                caseObject.caseCategory.text
                    .size(MySize.size10)
                    .color(ThemeColors.testGrey)
                    .fontWeight(FontWeight.w400)
                    .textStyle(GoogleFonts.openSans())
                    .make(),
              ]),
              SizedBox(height: MySize.size2),
              Row(children: [
                "${AppLocalizations.of(context)!.location}: "
                    .text
                    .size(MySize.size10)
                    .color(ThemeColors.textGrey)
                    .fontWeight(FontWeight.w600)
                    .textStyle(GoogleFonts.poppins())
                    .make(),
                "I-10/3 Islamabad"
                    .text
                    .size(MySize.size10)
                    .color(ThemeColors.testGrey)
                    .fontWeight(FontWeight.w400)
                    .textStyle(GoogleFonts.openSans())
                    .make(),
              ]),
              SizedBox(height: MySize.size2),

              SizedBox(height: MySize.size8),
              Text(
                  "${caseObject.caseDescription.substring(0, 70)}...", // Truncate after 70 characters
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: GoogleFonts.openSans(
                      color: ThemeColors.lightMainColor,
                      fontSize: MySize.size12,
                      fontWeight: FontWeight.w400)),
              SizedBox(height: MySize.size10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton.icon(
                    icon: SizedBox(
                        height: 25, width: 25, child: Image.asset(imgClothes)),
                    onPressed: () {},
                    label:
                        "Donate Now!".text.color(ThemeColors.mainColor).make(),
                  ),
                  TextButton(
                      onPressed: () {},
                      child: "Read more..."
                          .text
                          .size(MySize.size18)
                          .color(ThemeColors.secondaryColor)
                          .make())
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}

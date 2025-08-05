// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:khubaib_app/cores/helper/mySize.dart';
import 'package:khubaib_app/cores/helper/theme_helper.dart';
import 'package:khubaib_app/features/cases/cases_card/cases_card.dart';
import 'package:khubaib_app/features/cases/cases_card/project_card.dart';
import 'package:khubaib_app/features/cases/cases_provider.dart';
import 'package:khubaib_app/features/cases/models/case_model.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

class CasesView extends StatefulWidget {
  const CasesView({super.key});

  @override
  State<CasesView> createState() => _CasesViewState();
}

class _CasesViewState extends State<CasesView> {
  Case myCase = Case(
    caseId: 'CRN-2024-0628-0001',
    title: 'Ghaza Hunger Crisis',
    filedDate: DateTime(2024, 05, 15),
    caseDescription:
        """ The Gaza Hunger Crisis is a devastating humanitarian emergency that has escalated due to a combination of conflict, economic blockade, and limited access to essential resources. Located in the Palestinian territory, the Gaza Strip is home to over two million people, many of whom live in extreme poverty. The situation has worsened significantly in recent years due to ongoing conflict between Israel and Palestinian factions, compounded by an economic blockade that severely restricts the flow of goods, services, and humanitarian aid into the region.
The blockade, imposed by Israel and Egypt since 2007, has had a catastrophic effect on Gaza’s economy. It has led to widespread unemployment, high food insecurity, and a collapsing infrastructure. Many residents rely on aid to meet basic needs, with the United Nations estimating that nearly 80% of Gaza’s population is dependent on humanitarian assistance. The crisis is exacerbated by the frequent airstrikes and military operations that target infrastructure, including power plants, water supplies, and hospitals, making it nearly impossible for aid organizations to reach those in need.
The hunger crisis in Gaza is a direct result of these circumstances. Food production within the region is minimal due to the lack of agricultural resources, limited access to arable land, and restricted fishing zones. Even when food is available, it is often too expensive for the average person, with inflation driving up prices and diminishing the purchasing power of the population. Basic food staples such as bread, cooking oil, and vegetables are often out of reach for many families. Malnutrition rates are rising, with children and vulnerable populations being the most affected. The World Health Organization has reported an increase in cases of stunted growth, wasting, and other diet-related health issues.
Access to clean water and sanitation also plays a critical role in the hunger crisis. The Gaza Strip’s water supply is under immense strain, with much of the water contaminated and inadequate for daily needs. This has led to an increase in waterborne diseases, further endangering public health. The lack of electricity to pump and purify water further complicates the situation.
Efforts to address the Gaza Hunger Crisis have been hindered by the political and logistical challenges within the region. Humanitarian organizations face obstacles in delivering aid due to restrictions on imports and exports, security concerns, and blockages at border crossings. Despite the best efforts of international agencies, the scale of the crisis continues to grow as the blockade remains in place and violence continues to disrupt the fragile region.
The Gaza Hunger Crisis is not just a food shortage; it is a profound violation of basic human rights. People in Gaza are being deprived of their dignity, freedom, and the ability to provide for themselves and their families. International calls for a change in policy and greater humanitarian support continue to grow, urging both political solutions to the conflict and immediate action to alleviate the suffering of Gaza's population. Without meaningful change, the prospects for peace, stability, and recovery remain bleak.""",
    caseCategory: 'Family',
    documentPath: 'path/to/documents/trademark_infringement_complaint.pdf',
    caseStatus: 'Pending',
  );

  Case myCase2 = Case(
    caseId: 'CRN-2024-0628-0002',
    title: 'Khubaib College Rara',
    filedDate: DateTime(2024, 05, 15),
    caseDescription:
        """Khubaib College Rara: A Hub of Education and Community Empowerment
Khubaib College Rara, situated in the remote area of Rara, has become a beacon of education and community development for the surrounding region. Established with the vision of providing quality education to students in a region with limited educational resources, the college has become an essential institution for academic growth and social upliftment. The college not only focuses on academics but also plays a vital role in nurturing the personal development and well-being of its students and the community at large.
Rara, a region known for its scenic beauty and rich cultural heritage, has faced challenges in terms of educational infrastructure. Despite these challenges, Khubaib College has emerged as a key player in addressing the educational needs of the local population. The college offers a range of academic programs, including undergraduate and diploma courses, designed to provide students with the skills and knowledge they need to succeed in a rapidly changing world. The curriculum is carefully designed to ensure that students are equipped with both theoretical knowledge and practical experience, preparing them for various career paths.
One of the key aspects of Khubaib College Rara is its commitment to accessible education. Recognizing the financial and geographical barriers that many students in the region face, the college strives to make education affordable and accessible to all. Scholarships and financial aid programs are available to help students from underprivileged backgrounds pursue their academic dreams. The college has also taken steps to improve transportation facilities, ensuring that students from rural areas can attend classes without facing significant difficulties.
Beyond academics, Khubaib College Rara places a strong emphasis on character building and community service. The college encourages students to engage in extracurricular activities, leadership development programs, and social work. These initiatives aim to create well-rounded individuals who not only excel in their chosen fields but also contribute positively to society. Students are actively involved in community outreach programs, helping to address local issues such as healthcare, education, and environmental conservation.
Despite the challenges posed by the region’s isolation and limited resources, Khubaib College Rara continues to thrive. The dedicated faculty and staff work tirelessly to provide high-quality education and support to students, while the college’s infrastructure is continually being improved to meet the growing demands of the student body. The college has become a symbol of hope for the people of Rara, providing opportunities for education and personal growth that were once out of reach for many.
Khubaib College Rara’s impact goes beyond education. It has become a vital institution that brings together students, educators, and community members to build a stronger, more resilient society. Through its unwavering commitment to education, empowerment, and social responsibility, the college has played a significant role in transforming the lives of individuals and the community as a whole. As it continues to grow, Khubaib College Rara remains dedicated to its mission of providing accessible, high-quality education and fostering positive change in the region.
 """,
    caseCategory: 'Family',
    documentPath: 'path/to/documents/trademark_infringement_complaint.pdf',
    caseStatus: 'Pending',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.whiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: MySize.size20),
        child: Consumer(
          builder: (context, CasesProvider casesProvider, child) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: MySize.size25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        child: Padding(
                          padding: EdgeInsets.all(MySize.size5),
                          child: const Icon(
                            Icons.cameraswitch_rounded,
                            size: 25,
                            color: ThemeColors.lightMainColor,
                          ),
                        ),
                      ),
                      SizedBox(width: MySize.size10),
                      "Media and Donation Calls"
                          .text
                          .size(MySize.size19)
                          .color(ThemeColors.mainColor)
                          .fontWeight(FontWeight.w600)
                          .textStyle(GoogleFonts.nunitoSans())
                          .make(),
                      Icon(
                        Icons.keyboard_double_arrow_down,
                        color: ThemeColors.primaryColor,
                        size: MySize.size20,
                      )
                    ],
                  ),
                  const Row(
                    children: [
                      Icon(Icons.more_vert_rounded, color: ThemeColors.black)
                    ],
                  ),
                ],
              ),
              SizedBox(height: MySize.size25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      casesProvider.updateSelectedIndex(0);
                    },
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Icon(
                            //   Icons.bookmarks_outlined,
                            //   color: casesProvider.selectedIndex == 0
                            //       ? ThemeColors.primaryColor
                            //       : ThemeColors.navBarGrey,
                            // ),
                            // SizedBox(width: MySize.size6),
                            "Donation Cases"
                                .text
                                .size(MySize.size16)
                                .color(casesProvider.selectedIndex == 0
                                    ? ThemeColors.primaryColor
                                    : ThemeColors.navBarGrey)
                                .fontWeight(FontWeight.w600)
                                .textStyle(GoogleFonts.nunitoSans())
                                .make(),
                          ],
                        ),
                        SizedBox(height: MySize.size10),
                        Container(
                          height: 1,
                          width: MySize.safeWidth / 2 - MySize.size25,
                          color: casesProvider.selectedIndex == 0
                              ? ThemeColors.primaryColor
                              : ThemeColors.navBarGrey,
                        )
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      casesProvider.updateSelectedIndex(1);
                    },
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Icon(
                            //   Icons.file_download_rounded,
                            //   color: casesProvider.selectedIndex == 1
                            //       ? ThemeColors.primaryColor
                            //       : ThemeColors.navBarGrey,
                            // ),
                            // SizedBox(width: MySize.size6),
                            "Khubaib Projects"
                                .text
                                .size(MySize.size16)
                                .color(casesProvider.selectedIndex == 1
                                    ? ThemeColors.primaryColor
                                    : ThemeColors.navBarGrey)
                                .fontWeight(FontWeight.w600)
                                .textStyle(GoogleFonts.nunitoSans())
                                .make(),
                          ],
                        ),
                        SizedBox(height: MySize.size10),
                        Row(
                          children: [
                            Container(
                              height: 1,
                              width: MySize.safeWidth / 2 - MySize.size25,
                              color: casesProvider.selectedIndex == 1
                                  ? ThemeColors.primaryColor
                                  : ThemeColors.navBarGrey,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: MySize.size25),
              casesProvider.selectedIndex == 0
                  ? SizedBox(
                      height: MySize.screenHeight * 0.62,
                      child: SingleChildScrollView(
                        child: Column(
                            children: List.generate(
                                6,
                                (index) => Column(children: [
                                      CasesCard(caseObject: myCase),
                                      SizedBox(height: MySize.size10)
                                    ]))),
                      ),
                    )
                  : SizedBox(
                      height: MySize.screenHeight * 0.62,
                      child: SingleChildScrollView(
                        child: Column(
                            children: List.generate(
                                2,
                                (index) => Column(children: [
                                      ProjectCard(caseObject: myCase2),
                                      SizedBox(height: MySize.size10)
                                    ]))),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

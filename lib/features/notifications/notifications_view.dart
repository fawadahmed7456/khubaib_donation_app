// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:khubaib_app/cores/helper/mySize.dart';
import 'package:khubaib_app/cores/helper/theme_helper.dart';
import 'package:khubaib_app/features/cases/cases_provider.dart';
import 'package:khubaib_app/features/notifications/notification_card.dart';
import 'package:khubaib_app/features/notifications/notification_model.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  NotificationModel notificationModel = NotificationModel(
      pictureUrl:
          "https://www.google.com/search?q=network+imgae&rlz=1C1GCEU_enPK1122PK1122&oq=network+imgae&gs_lcrp=EgZjaHJvbWUyBggAEEUYOdIBCTQ0NjVqMGoxNagCCLACAQ&sourceid=chrome&ie=UTF-8#vhid=Uoio-7kFlO7WmM&vssid=_UzSDZ4vgEPDxi-gPsqLSEA_42",
      title: "Donation",
      description: "Familt Calls",
      category: "education",
      dateTime: DateTime.now());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ThemeColors.whiteColor,
        body: Padding(
            padding: EdgeInsets.symmetric(horizontal: MySize.size20),
            child: Consumer(
                builder: (context, CasesProvider casesProvider, child) =>
                    SingleChildScrollView(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: MySize.size25),
                            Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        child: Padding(
                                          padding: EdgeInsets.all(MySize.size5),
                                          child: const Icon(
                                            Icons.notifications_on_outlined,
                                            size: 25,
                                            color: ThemeColors.lightMainColor,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: MySize.size10),
                                      "Notification Updates"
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
                                  const Row(children: [
                                    Icon(Icons.more_vert_rounded,
                                        color: ThemeColors.black)
                                  ])
                                ]),
                            Column(
                                children: List.generate(
                                    12,
                                    (index) => Column(children: [
                                          NotificationCard(
                                              notification: notificationModel),
                                        ])))
                          ]),
                    ))));
  }
}

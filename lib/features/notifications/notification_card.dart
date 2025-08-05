import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:khubaib_app/cores/helper/constant.dart';
import 'package:khubaib_app/cores/helper/mySize.dart';
import 'package:khubaib_app/cores/helper/theme_helper.dart';
import 'package:khubaib_app/features/notifications/notification_model.dart';
import 'package:velocity_x/velocity_x.dart';

class NotificationCard extends StatelessWidget {
  final NotificationModel notification;

  const NotificationCard({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
          vertical: MySize.size6, horizontal: MySize.size5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: MySize.size5,
      child: Padding(
        padding: EdgeInsets.all(MySize.size5),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(imgFavoriteFood),
            ),
            SizedBox(width: MySize.size10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.title,
                    style: TextStyle(
                      fontSize: MySize.size18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: MySize.size5),
                  Text(
                    notification.description,
                    style: TextStyle(
                      fontSize: MySize.size14,
                      color: Colors.grey[700],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: MySize.size10),
                  Row(
                    children: [
                      Icon(
                        Icons.category,
                        size: MySize.size15,
                        color: Colors.blue,
                      ),
                      SizedBox(width: MySize.size5),
                      Text(
                        notification.category,
                        style: TextStyle(
                          fontSize: MySize.size12,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: MySize.size5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${notification.dateTime.day}/${notification.dateTime.month}/${notification.dateTime.year} - ${notification.dateTime.hour}:${notification.dateTime.minute}",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                      TextButton(
                          onPressed: () {},
                          child: "Mark as Read"
                              .text
                              .color(ThemeColors.mainColor)
                              .size(MySize.size10)
                              .fontWeight(FontWeight.w600)
                              .textStyle(GoogleFonts.nunitoSans())
                              .make())
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.notifications_active,
              size: MySize.size30,
              color: ThemeColors.lightMainColor,
            ),
          ],
        ),
      ),
    );
  }
}

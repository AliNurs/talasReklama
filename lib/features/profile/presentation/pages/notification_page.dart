import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  NotificationPageState createState() => NotificationPageState();
}

class NotificationPageState extends State<NotificationPage> {
  bool isSwitched = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 32, color: AppColors.black),
        ),
        title: Text(
          "Уведомления",
          style: TextStyle(
            fontSize: 16,
            color: AppColors.black,
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 31),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(color: Color(0xffF5F5F5)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "Получать уведомления",
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.black,
                      fontFamily: 'Montserrat',
                    ),
                  ),
                  Switch(
                    value: isSwitched,
                    onChanged: (value) {
                      setState(() {
                        if (isSwitched) {
                          inactiveThumbColor:
                          Colors.white;
                          inactiveTrackColor:
                          Color(0xFFE0E0E0);
                          Colors.grey;
                        } else {
                          activeTrackColor:
                          Color(0xFFFE5901);
                          activeThumbColor:
                          Color(0xFFFFFFFF);
                        }
                      });
                    },
                    activeTrackColor: Color(0xFFFE5901),
                    activeThumbColor: Color(0xFFFFFFFF),
                    inactiveThumbColor: Colors.white,
                    inactiveTrackColor: Color(0xFFE0E0E0),
                  ),
                ],
              ),
            ),
            SizedBox(height: 31),
            Container(
              padding: const EdgeInsets.all(8),
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start, // выравнивание по верхнему краю
                children: [
                  Image.asset(
                    'assets/images/notification_image.png',
                    width: 50,
                    height: 50,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Ваше объявление прошло модерацию",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text("Теперь оно доступно другим пользователям"),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              "12.03.2025 10:15",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(8),
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start, // выравнивание по верхнему краю
                children: [
                  Image.asset(
                    'assets/images/notification_image.png',
                    width: 50,
                    height: 50,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Ваше объявление отклонено",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text("Причина: не достаточно информации"),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              "12.03.2025 10:15",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(8),
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start, // выравнивание по верхнему краю
                children: [
                  Image.asset(
                    'assets/images/notification_image.png',
                    width: 50,
                    height: 50,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Ваше объявление на  модерации  ",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text("Проверка занимает до 24 часов"),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              "12.03.2025 10:15",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

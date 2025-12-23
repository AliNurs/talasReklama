import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  ChatPageState createState() => ChatPageState();
}

class ChatPageState extends State<ChatPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset('assets/images/messages.jpg', width: 212, height: 217),
          SizedBox(height: 32),
          Text(
            "Функция чата будет доступна в следующих версиях.",
            textAlign: TextAlign.center,
            style: AppTextStyles.h2,
          ),
          SizedBox(height: 8),
          Center(
            child: Text(
              "   Общение пока идет через контакты в\n объявлениях (телефон, WhatsApp, Telegram).",
              style: AppTextStyles.body,
            ),
          ),
        ],
      ),
    );
  }
}

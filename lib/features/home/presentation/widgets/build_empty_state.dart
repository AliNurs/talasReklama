import 'package:flutter/material.dart';

class BuildEmptyState extends StatelessWidget {
  const BuildEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    // LayoutBuilder экрандын бийиктигин так өлчөп берет
    return LayoutBuilder(
      builder: (context, constraints) {
        return ListView(
          // Бул жер маанилүү! RefreshIndicator иштеши үчүн AlwaysScrollableScrollPhysics керек
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            Container(
              // Контейнердин бийиктиги экрандын бийиктигине барабар болушу керек
              height: constraints.maxHeight,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center, // Ортого коет
                children: [
                  // Сүрөттүн форматын текшерип ал (jpg же png)
                  Image.asset(
                    'assets/images/faq.jpg',
                    height: 250,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.image_not_supported,
                      size: 100,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    "Объявлений пока нет",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Мы добавляем товара как только мы\nможем",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, color: Colors.grey),
                  ),
                  // Текст ылдыйга жабышып калбашы үчүн кичинекей боштук
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

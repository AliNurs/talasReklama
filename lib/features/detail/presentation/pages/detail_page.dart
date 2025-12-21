import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:talas_jarnama/features/main/presentation/pages/main_nav_bar.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  int currentIndex = 0;
  bool isInCart = false;

  final List<String> images = [
    'assets/images/leptop.png',
    'assets/images/leptop.png',
    'assets/images/leptop.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// 🔝 APPBAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
           onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => MainNavBar()),
          ),
          icon: SvgPicture.asset(
            'assets/icons/back.svg',
            colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
          ),

        ),
        actions: [
          IconButton(
            icon: SvgPicture.asset(
              'assets/icons/share.svg',
              colorFilter: const ColorFilter.mode(
                Colors.black,
                BlendMode.srcIn,
              ),
            ),
            onPressed: () {},
          ),
        ],
      ),

      /// 🔥 BODY
      body: Column(
        children: [
          /// 🖼️ IMAGE SLIDER (SWIPE 100% ИШТЕЙТ)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: 260,
                width: double.infinity,
                child: PageView.builder(
                  physics: const PageScrollPhysics(),
                  itemCount: images.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Image.asset(images[index], fit: BoxFit.cover);
                  },
                ),
              ),
            ),
          ),

          const SizedBox(height: 8),

          /// 🔘 INDICATOR
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              images.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: currentIndex == index ? 12 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: currentIndex == index
                      ? AppColors.primary
                      : Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          /// 👇 ТӨМӨНКҮ БӨЛҮК ГАНА SCROLL БОЛОТ
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// PRICE + BUTTON
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '510 c',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            if (!isInCart) {
                              setState(() {
                                isInCart = true;
                              });
                            }
                          },
                          icon: SvgPicture.asset(
                            isInCart
                                ? 'assets/icons/inbag.svg'
                                : 'assets/icons/bag.svg',
                            colorFilter: const ColorFilter.mode(
                              Colors.white,
                              BlendMode.srcIn,
                            ),
                          ),
                          label: Text(
                            isInCart ? 'Уже в корзине' : 'В корзину',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Сдается офисное помещение в центре Таласа',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: const [
                        Text(
                          'Категория: ',
                          style: TextStyle(color: Colors.grey),
                        ),
                        Text('Офис, аренда квартир'),
                      ],
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Описание:',
                      style: TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Просторный офис с ремонтом, подходит для бизнеса или стартапа. '
                      'Есть интернет, кондиционер и сигнализация. '
                      'Рядом школа, магазины и остановки.',
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: const [
                        Text('Создано: ', style: TextStyle(color: Colors.grey)),
                        Text('12.12.2022'),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: const [
                        Text(
                          'Местоположение: ',
                          style: TextStyle(color: Colors.grey),
                        ),
                        Text('Город Бишкек'),
                      ],
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Контакты:',
                      style: TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 22,
                          backgroundImage: NetworkImage(
                            'https://i.pravatar.cc/150',
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'Аман Аманов',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        IconButton(
                          icon: Image.asset(
                            'assets/icons/phone.png',
                            width: 24,
                            height: 24,
                          ),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.message,
                            color: AppColors.primary,
                          ),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.send,
                            color: AppColors.primary,
                          ),
                          onPressed: () {},
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

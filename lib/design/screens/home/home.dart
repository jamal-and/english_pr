import 'package:english_pr/logic/routes.dart';
import 'package:english_pr/logic/utils/assets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../general_exports.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            color: AppColors.primary,
            child: SvgPicture.asset(
              Assets.assetsIconsPattern,
              fit: BoxFit.cover,
            ),
          ),
          CustomScrollView(
            slivers: [
              SliverAppBar(
                backgroundColor: AppColors.primary.withOpacity(0.8),
                expandedHeight: 150.0,
                floating: false,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    widget.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontFamily: 'Laila',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  centerTitle: true,
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      generalBox,
                      PromoCard(
                        title: 'Practice Your\nPhrases/Quotes',
                        onPress: () {
                          Get.toNamed(routePractice);
                        },
                      ),
                      PromoCard(
                        alignment: AlignmentDirectional.centerEnd,
                        title: '500 Quotes\nChallenge',
                        onPress: () {
                          Get.toNamed(
                            routeQuotesChallenge,
                            arguments: MyStorage().f500QuotesChallenge,
                          );
                        },
                      ),
                      PromoCard(
                        title: 'Favorite Phrases',
                        onPress: () {
                          Get.toNamed(
                            routeQuotesChallenge,
                          );
                        },
                      ),
                      generalBox,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

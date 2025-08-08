import 'package:english_pr/general_exports.dart';
import 'package:english_pr/logic/utils/assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class ListedScreen extends StatelessWidget {
  const ListedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ListedController>(
      init: ListedController(),
      builder: (ListedController controller) {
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
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: generalPadding,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CupertinoButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {
                              Get.back();
                            },
                            minimumSize: const Size(0, 0),
                            child: Icon(
                              CupertinoIcons.back,
                              color: AppColors.white,
                              size: horizontalSpacing * 1.5,
                            ),
                          ),
                          generalSmallBox,
                          Expanded(
                            child: CupertinoSearchTextField(
                              backgroundColor: AppColors.white,
                              onChanged: controller.onSearch,
                              controller: controller.textEditingController,
                            ),
                          ),
                        ],
                      ),
                      generalBox,
                      Row(
                        children: [
                          TagItem(
                            onPress: () {
                              controller.showDone = !controller.showDone;
                              controller.showTodo = false;
                              controller.filter();
                            },
                            isActive: controller.showDone,
                            text: 'Done',
                          ),
                          generalSmallBox,
                          TagItem(
                            onPress: () {
                              controller.showTodo = !controller.showTodo;
                              controller.showDone = false;
                              controller.filter();
                            },
                            isActive: controller.showTodo,
                            text: 'Todo',
                          ),
                          generalSmallBox,
                          TagItem(
                            onPress: () {
                              controller.showFav = !controller.showFav;
                              controller.filter();
                            },
                            isActive: controller.showFav,
                            text: 'Favorite',
                          )
                        ],
                      ),
                      Expanded(
                        child: ListView.builder(
                          itemCount: controller.list2view.length,
                          padding: EdgeInsets.symmetric(
                            vertical: verticalSpacing / 2,
                          ),
                          itemBuilder: (context, index) {
                            Map item = controller.list2view[index];
                            return GestureDetector(
                              onTap: () {
                                controller.onItemPress(item);
                              },
                              child: Container(
                                decoration: cardDecoration().copyWith(
                                  gradient: LinearGradient(
                                    colors: [
                                      AppColors.primary.withOpacity(0.8),
                                      AppColors.primary,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  border: Border.all(
                                    color: AppColors.white,
                                    width: 2,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.black.withOpacity(0.2),
                                      blurRadius: 10,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                padding: generalPadding,
                                margin: EdgeInsets.symmetric(
                                  vertical: verticalSpacing / 2,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item['text'],
                                        style: textStyle16White,
                                      ),
                                    ),
                                    generalSmallBox,
                                    Container(
                                      decoration: circleDecoration(
                                        color: item['isDone']
                                            ? Colors.green
                                            : Colors.grey.withOpacity(0.3),
                                      ),
                                      child: Icon(
                                        CupertinoIcons.check_mark,
                                        color: item['isDone']
                                            ? Colors.white
                                            : Colors.white.withOpacity(0.5),
                                      ),
                                    ),
                                    generalSmallBox,
                                    GestureDetector(
                                      onTap: () {
                                        if (isInFavorite(item)) {
                                          controller.removeFromFav(item);
                                        } else {
                                          controller.addToFav(item);
                                        }
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          vertical: verticalSpacing / 2,
                                        ),
                                        color: Colors.transparent,
                                        child: Icon(
                                          isInFavorite(item)
                                              ? Icons.favorite
                                              : Icons.favorite_outline,
                                          color: AppColors.white,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class TagItem extends StatelessWidget {
  const TagItem({
    super.key,
    required this.onPress,
    required this.isActive,
    required this.text,
  });
  final Function() onPress;
  final bool isActive;
  final String text;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        decoration: cardDecoration(
          color: isActive
              ? AppColors.white
              : AppColors.shapeBackground.withOpacity(0.5),
        ).copyWith(
          border: Border.all(
            color: AppColors.white,
            width: 1,
          ),
        ),
        padding: EdgeInsets.symmetric(
          vertical: verticalSpacing / 4,
          horizontal: horizontalSpacing,
        ),
        child: Text(
          text,
          style: textStyle14White.copyWith(
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            color: isActive ? AppColors.textColor : AppColors.grey,
          ),
        ),
      ),
    );
  }
}

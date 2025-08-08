import 'package:english_pr/logic/utils/assets.dart';
import 'package:flutter_svg/svg.dart';

import '../../../general_exports.dart';

class PromoCard extends StatelessWidget {
  const PromoCard({
    Key? key,
    this.alignment = AlignmentDirectional.centerStart,
    required this.title,
    this.onPress,
  }) : super(key: key);
  final AlignmentGeometry alignment;
  final String title;
  final Function()? onPress;

  @override
  Widget build(BuildContext context) {
    double height = kDeviceHeight * 0.15;
    return GestureDetector(
      onTap: onPress,
      child: Align(
        alignment: alignment,
        child: Container(
          margin: generalPadding,
          width: kDeviceWidth * 0.8,
          height: height,
          decoration: cardDecoration(
            color: AppColors.primary,
          ).copyWith(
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
          child: Stack(
            children: [
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: SvgPicture.asset(
                  Assets.assetsIconsPattern,
                  fit: BoxFit.cover,
                  height: height + 20,
                  color: AppColors.white.withOpacity(0.1),
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: generalPadding,
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontFamily: 'Laila',
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: Colors.black,
                          blurRadius: 2,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

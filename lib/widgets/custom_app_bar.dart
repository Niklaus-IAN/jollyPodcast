import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:jollyapp/theme/color.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  const CustomAppBar({
    super.key,
    this.title,
    this.showBackButton = false,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Container(
        height: showBackButton ? 150 : 100,
        color: secondaryColor,
        padding: const EdgeInsets.only(top: 40, left: 16, right: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// LEFT SECTION (LOGO + BACK BUTTON)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  'assets/images/smallJolly.png',
                  height: 32,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 10),

                if (showBackButton)
                  OutlinedButton(
                    onPressed:
                    onBackPressed ?? () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5.0),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.chevron_left,
                            color: Colors.white, size: 18),
                        SizedBox(width: 4),
                        Text(
                          'Go back',
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),
                      ],
                    ),
                  ),
              ],
            ),

            const Spacer(),

            /// TITLE (CENTERED RELATIVELY)
            if (title != null)
              Text(
                title!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

            const Spacer(),

            /// RIGHT ACTIONS
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey[700],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/images/person.png',
                    width: 28,
                    height: 28,
                  ),
                  const SizedBox(width: 20),
                  SvgPicture.asset('assets/icons/bell.svg'),
                  const SizedBox(width: 20),
                  SvgPicture.asset('assets/icons/search.svg'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(150);
}


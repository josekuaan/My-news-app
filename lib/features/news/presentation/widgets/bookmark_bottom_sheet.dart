import 'package:flutter/material.dart';

/// Bottom sheet with a bookmark/save action for a news article.
class BookmarkBottomSheet extends StatelessWidget {
  const BookmarkBottomSheet({super.key});

  /// Shows the bookmark bottom sheet and returns when dismissed.
  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      isDismissible: true,
      context: context,
      backgroundColor: Colors.white,
      constraints: const BoxConstraints(maxWidth: double.infinity),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(13),
          topRight: Radius.circular(13),
        ),
      ),
      builder: (_) => const BookmarkBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.1,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap: () => Navigator.pop(context),
            child: const Row(
              children: [
                Icon(Icons.bookmark_border_outlined),
                Text(
                  ' Save',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Roboto',
                    color: Colors.black,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

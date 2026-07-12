import 'package:flutter/material.dart';

/// Mixin providing common UI feedback utilities.
mixin UIToolMixin {
  void showMessage(
    String message,
    BuildContext context, {
    Color color = Colors.red,
    Color styleColor = Colors.white,
    bool status = false,
  }) {
    final snackBar = SnackBar(
      content: SizedBox(
        child: Row(
          children: [
            Icon(Icons.check_circle, color: status ? Colors.green : styleColor),
            const SizedBox(width: 4),
            Flexible(
              child: SizedBox(
                width: 330,
                child: Text(
                  message,
                  style: TextStyle(color: styleColor),
                  softWrap: true,
                ),
              ),
            ),
          ],
        ),
      ),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
      margin: EdgeInsets.only(
        bottom: MediaQuery.of(context).size.height - 120,
        right: 20,
        left: 20,
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}

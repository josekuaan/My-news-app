import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

mixin UIToolMixin {
  void showMessage(
      String message,
      BuildContext context, {
        Color color = Colors.red,
        styleColor = Colors.white,
        bool status = false,
      }) {
    final snackBar = SnackBar(
      content: SizedBox(
        child: Row(
          children: [
            Icon(Icons.check_circle, color: status ? Colors.green : styleColor),
            SizedBox(width: 4),
            Flexible(
              child: SizedBox(
                width: 330,
                child: Text(
                  message,
                  style: TextStyle(color: styleColor),
                  softWrap: true,
                  // overflow: TextOverflow.ellipsis,
                  // maxLines: 2,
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
          left: 20),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

}

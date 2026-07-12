import 'package:flutter/material.dart';

enum AppButtonState { idle, loading }

class AppButton {
  static Widget blueButton(
    BuildContext context, {
    AppButtonState buttonState = AppButtonState.idle,
    String name = '',
    Function? apply,
  }) {
    return IgnorePointer(
      ignoring: buttonState == AppButtonState.loading,
      child: FractionallySizedBox(
        widthFactor: 1,
        child: ElevatedButton(
          style: ButtonStyle(
            padding: WidgetStateProperty.all(
              const EdgeInsets.symmetric(vertical: 13),
            ),
            backgroundColor: WidgetStateProperty.all(Colors.green),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            ),
          ),
          onPressed: () {
            if (apply != null) apply();
          },
          child: buttonState == AppButtonState.loading
              ? const SizedBox(
                  height: 25,
                  width: 25,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: Colors.white54,
                      strokeWidth: 2,
                    ),
                  ),
                )
              : Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
        ),
      ),
    );
  }
}

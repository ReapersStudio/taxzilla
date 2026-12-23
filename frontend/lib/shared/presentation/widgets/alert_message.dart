import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:uicons/uicons.dart';

class AlertMessage {
  BuildContext context;

  AlertMessage(this.context);

  void show(AlertType type, String title, {String? message}) {
    double width = MediaQuery.sizeOf(context).width;

    Duration duration = type == AlertType.success
        ? const Duration(seconds: 1)
        : const Duration(seconds: 4);
    SnackBar snackBar = SnackBar(
      duration: duration,
      backgroundColor: Colors.transparent,
      behavior: SnackBarBehavior.floating,
      elevation: 0,
      margin: EdgeInsets.only(
        bottom: MediaQuery.sizeOf(context).height - 144,
        left: 16,
      ),
      content: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Expanded(child: SizedBox()),
          Container(
              constraints: BoxConstraints(
                maxWidth: width > 420 ? 360 : width - 72,
                minWidth: 196,
                minHeight: 48,
              ),
              decoration: BoxDecoration(
                color: type.color,
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    offset: Offset.zero,
                    color: Colors.black12,
                    blurRadius: 16,
                    spreadRadius: 2,
                  ),
                ],
                borderRadius: 8.circularBorderRadius,
              ),
              child: Padding(
                padding: 8.allPadding,
                child: Row(
                  children: [
                    Padding(
                      padding: (8.0, 2.0).symmetricPadding,
                      child: Icon(
                        UIcons.regularRounded.exclamation,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(color: Colors.white),
                          ),
                          if (message != null) ...[
                            4.vspace,
                            Text(
                              message,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: Colors.white,
                                  ),
                            )
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  void showSuccess(String title, {String? message}) {
    show(AlertType.success, title, message: message);
  }

  void showError(String title, {String? message}) {
    show(AlertType.error, title, message: message);
  }

  void showInfo(String title, {String? message}) {
    show(AlertType.info, title, message: message);
  }

  void showWarning(String title, {String? message}) {
    show(AlertType.warning, title, message: message);
  }
}

enum AlertType {
  error(Colors.red),
  success(Colors.green),
  info(Colors.indigoAccent),
  warning(Colors.amber);

  const AlertType(this.color);

  final Color color;
}

extension AlertMessageExtension on BuildContext {
  void showError(String title, {String? message}) =>
      AlertMessage(this).showError(title, message: message);

  void showSuccess(String title, {String? message}) =>
      AlertMessage(this).showSuccess(title, message: message);

  void showInfo(String title, {String? message}) =>
      AlertMessage(this).showInfo(title, message: message);

  void showWarning(String title, {String? message}) =>
      AlertMessage(this).showWarning(title, message: message);
}

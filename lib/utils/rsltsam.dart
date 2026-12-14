import 'package:jaspr/jaspr.dart';
import 'dart:html' as html;

enum ContentType { success, failure, warning, help }

abstract class RSLTSAM {
  /// ==========================================
  /// LOGGING
  /// ==========================================
  static void reosparkLog(String logMsg, {String logAt = "", String fileName = ""}) {
    if (kDebugMode) {
      print("""
      ---------- ReoSpark  LOG ---------------
      File Name: $fileName
      Function/Class: $logAt
      --------------***-----------------
      MESSAGE:  ->  $logMsg
      ----------------------------------
      """);
    }
  }

  /// ==========================================
  /// SNACKBAR (Web Native)
  /// ==========================================
  static void showSnack({
    String message = "",
    ContentType contentType = ContentType.success,
    String title = "Alert!!",
  }) {
    if (!kIsWeb) return;

    String bgColor = '#16AE26'; // Default Success (Green)
    if (contentType == ContentType.failure) bgColor = '#D00E0E'; // Red
    if (contentType == ContentType.warning) bgColor = '#EB8600'; // Orange
    if (contentType == ContentType.help) bgColor = '#066199'; // Blue

    final snack = html.DivElement()
      ..style.position = 'fixed'
      ..style.bottom = '20px'
      ..style.right = '20px'
      ..style.backgroundColor = bgColor
      ..style.color = 'white'
      ..style.padding = '16px 24px'
      ..style.borderRadius = '8px'
      ..style.boxShadow = '0 4px 12px rgba(0,0,0,0.15)'
      ..style.zIndex = '9999'
      ..style.transition = 'opacity 0.4s ease-in-out'
      ..style.fontFamily = 'Inter, sans-serif'
      ..innerHtml = '<div style="font-size: 16px; font-weight: bold; margin-bottom: 5px;">$title</div><div style="font-size: 14px;">$message</div>';

    html.document.body?.append(snack);

    Future.delayed(const Duration(seconds: 3), () {
      snack.style.opacity = '0';
      Future.delayed(const Duration(milliseconds: 400), () => snack.remove());
    });
  }
  static void showPresenceAlertL({
    required String title,
    required String message,
    String confirmText = "Confirm",
    String cancelText = "Cancel",
    required void Function() onConfirm,
    required void Function() onCancel,
  }) {
    _buildWebDialog(title, message, confirmText, cancelText, onConfirm, onCancel, isLarge: true);
  }
  static void showPresenceAlert({
    required String title,
    required String message,
    String confirmText = "Confirm",
    String cancelText = "Cancel",
    required void Function() onConfirm,
    required void Function() onCancel,
  }) {
    _buildWebDialog(title, message, confirmText, cancelText, onConfirm, onCancel, isLarge: false);
  }
  static void _buildWebDialog(
      String title,
      String message,
      String confirmText,
      String cancelText,
      void Function() onConfirm,
      void Function() onCancel,
      {bool isLarge = false}
      ) {
    if (!kIsWeb) return;

    final overlay = html.DivElement()
      ..style.position = 'fixed'
      ..style.top = '0'
      ..style.left = '0'
      ..style.width = '100vw'
      ..style.height = '100vh'
      ..style.backgroundColor = 'rgba(0,0,0,0.5)'
      ..style.zIndex = '10000'
      ..style.display = 'flex'
      ..style.alignItems = 'center'
      ..style.justifyContent = 'center'
      ..style.fontFamily = 'Inter, sans-serif';

    final dialog = html.DivElement()
      ..style.backgroundColor = 'white'
      ..style.padding = isLarge ? '30px' : '24px'
      ..style.borderRadius = '12px'
      ..style.maxWidth = '400px'
      ..style.width = '90%'
      ..style.textAlign = isLarge ? 'center' : 'left'
      ..style.boxShadow = '0 10px 25px rgba(0,0,0,0.2)';

    final titleEl = html.HeadingElement.h3()
      ..text = title
      ..style.margin = '0 0 10px 0'
      ..style.fontSize = isLarge ? '20px' : '18px'
      ..style.color = '#1B1D24';
    final msgEl = html.ParagraphElement()
      ..text = message
      ..style.margin = '0 0 20px 0'
      ..style.fontSize = '14px'
      ..style.lineHeight = '1.5'
      ..style.color = '#757575';

    final btnContainer = html.DivElement()
      ..style.display = 'flex'
      ..style.gap = '15px'
      ..style.justifyContent = isLarge ? 'center' : 'space-between';

    final cancelBtn = html.ButtonElement()
      ..text = cancelText
      ..style.padding = '12px 20px'
      ..style.border = 'none'
      ..style.borderRadius = '8px'
      ..style.backgroundColor = '#EFF3FC'
      ..style.color = '#9D9D9D'
      ..style.cursor = 'pointer'
      ..style.fontWeight = 'bold'
      ..style.flex = '1';

    cancelBtn.onClick.listen((_) {
      overlay.remove();
      onCancel();
    });

    // Confirm Button
    final confirmBtn = html.ButtonElement()
      ..text = confirmText
      ..style.padding = '12px 20px'
      ..style.border = 'none'
      ..style.borderRadius = '8px'
      ..style.backgroundColor = '#A2629B'
      ..style.color = 'white'
      ..style.cursor = 'pointer'
      ..style.fontWeight = 'bold'
      ..style.flex = '1';

    confirmBtn.onClick.listen((_) {
      overlay.remove();
      onConfirm();
    });

    if (cancelText.isNotEmpty) btnContainer.append(cancelBtn);
    if (confirmText.isNotEmpty) btnContainer.append(confirmBtn);

    dialog.append(titleEl);
    dialog.append(msgEl);
    dialog.append(btnContainer);
    overlay.append(dialog);

    html.document.body?.append(overlay);
  }
}
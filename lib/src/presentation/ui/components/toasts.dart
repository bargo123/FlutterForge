import 'package:ai_flutter_generator/src/presentation/ui/components/flutter_forge_loading_indicator.dart';
import 'package:flutter/material.dart';

class FlutterForgeToasts {
  static final FlutterForgeToasts instance = FlutterForgeToasts._instance();
  FlutterForgeToasts._instance();
  static bool _isLoading = false;
  static void showLoading(BuildContext context) {
    if(_isLoading) return;
    _isLoading = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: FlutterForgeLoadingIndicator(),
      ),
    ).then((_){
      _isLoading = false;
    });
  }
  static void hideLoading(BuildContext context) {
    if(!_isLoading) return;
    Navigator.of(context).pop();
  }
}

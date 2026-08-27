import 'package:flutter/foundation.dart';

class AdsService extends ChangeNotifier {
  bool _showAds = true;

  bool get showAds => _showAds;

  void setShowAds(bool value) {
    _showAds = value;
    notifyListeners();
  }
}

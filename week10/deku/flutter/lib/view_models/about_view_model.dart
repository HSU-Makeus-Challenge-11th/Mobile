import 'package:flutter/foundation.dart';

import '../data/services/app_info_service.dart';

class AboutViewModel extends ChangeNotifier {
  AboutViewModel(this._service);

  final AppInfoService _service;
  String version = '버전 확인 중';

  Future<void> load() async {
    try {
      version = await _service.readVersion();
    } catch (_) {
      version = '버전을 확인할 수 없음';
    }
    notifyListeners();
  }
}

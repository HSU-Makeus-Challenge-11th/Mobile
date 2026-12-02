import 'package:package_info_plus/package_info_plus.dart';

/// 10주차: 설치된 앱의 버전 정보를 읽는다.
/// pubspec.yaml의 version(1.0.0+1)이 빌드 시 앱에 들어가고, 실행 중에 그 값을 읽어 온다.
class AppInfoService {
  Future<String> getVersionLabel() async {
    final info = await PackageInfo.fromPlatform();
    return '${info.version} (${info.buildNumber})';
  }
}

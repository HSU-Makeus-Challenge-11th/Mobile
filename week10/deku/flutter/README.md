# MovieLog — 10주차 과제

`week09/deku-flutter` 브랜치의 Flutter 앱을 복사해 릴리스 배포 준비와 앱 정보 화면을 추가했습니다.

## 구현

- Android 앱 이름을 `MovieLog`, application ID를 `com.makeus.movielog.app`으로 설정하고 Kotlin 패키지와 namespace를 변경했습니다. iOS 표시 이름과 bundle ID도 맞췄습니다.
- 기존 MovieLog 로고로 Android/iOS 런처 아이콘과 네이티브 스플래시를 생성했습니다. 스플래시 배경색은 `#FAF9F5`입니다.
- 내 프로필의 정보 아이콘에서 `/my/about`으로 이동합니다. `package_info_plus`가 설치된 앱의 버전을 읽어 `1.0.0+1`로 표시합니다.
- 앱 정보에 TMDB 공식 로고와 `This product uses the TMDB API but is not endorsed or certified by TMDB.` 문구를 넣었습니다.
- Android release 서명은 `android/key.properties`가 가리키는 업로드 키스토어를 사용합니다. `.env`, 키 설정, 키스토어와 테스트 계정은 Git에서 제외했습니다.

## 빌드와 확인

```sh
flutter pub get
dart run flutter_launcher_icons
dart run flutter_native_splash:create
flutter analyze
flutter test
flutter build apk --release
```

로컬에서 분석 오류 0건, 테스트 36개 통과, 릴리스 APK 빌드 및 서명 검증을 확인했습니다. Android 16 에뮬레이터에 APK를 설치해 로그인, 홈의 영화 로딩, 목록, 검색, 상세, 즐겨찾기 추가와 목록, 프로필, 앱 정보, 로그아웃을 확인했습니다. 최종 APK에서도 앱 정보의 TMDB 로고와 버전을 다시 확인했습니다.

APK: `build/app/outputs/flutter-apk/app-release.apk`

iOS는 표시 이름과 bundle ID 및 아이콘을 설정했지만, 이번 제출 범위의 릴리스 실행 검증은 Android에서 진행했습니다.

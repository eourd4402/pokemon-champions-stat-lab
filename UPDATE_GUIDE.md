# 업데이트 방법

## 데이터만 바꿀 때

`pokemon-champions-data` 저장소의 데이터 파일과 `manifest.json` 버전을 갱신합니다.
앱과 웹은 실행할 때 새 버전을 확인하고, 새 데이터를 내려받아 오프라인 캐시에 보관합니다.
APK를 다시 만들 필요가 없습니다.

Regulation M-C 자료를 바꿀 때는 데이터 저장소의 `data/champions-mc.json`을 수정하고
`npm run update`를 실행합니다. 그러면 이 파일의 해시와 새 데이터 버전이
`manifest.json`에 기록됩니다.

## v19.6을 처음 적용할 때

1. 제공된 데이터 ZIP 안의 내용으로 GitHub `pokemon-champions-data` 저장소를 교체합니다.
2. 브라우저에서 `.../pokemon-champions-data/main/manifest.json`을 열고
   `championsMc`, `championsLearnsets`, `showdownItems`, `showdownAbilities` 항목이 보이는지 확인합니다.
3. 이 앱 프로젝트를 영문 경로에 압축 해제합니다.
4. `START_ANDROID_STUDIO.bat`을 실행하거나 `npx cap sync android` 후 Android Studio를 엽니다.
5. APK/AAB를 새로 만들고 기존 앱 위에 설치합니다. 앱 데이터는 유지됩니다.

v19.6의 파티/배틀 시작 화면, 여러 파티 저장, 받은 피해 비교와 v19.5의 전체 도구 목록, 성별 폼 구분, 메가스톤 숨김은 앱 코드 변경이므로 데이터 저장소만 바꿔서는
나타나지 않습니다. 새 APK/AAB를 한 번 설치한 뒤에는 M-C 자료와 기술 습득표가
GitHub에서 자동 갱신됩니다.

## 검색·필터·계산·화면 기능을 바꿀 때

1. `www` 내부 파일을 수정합니다.
2. GitHub에 올리면 웹은 GitHub Pages 작업으로 갱신됩니다.
3. Android 앱에는 다음 명령으로 같은 `www`를 복사합니다.

```bat
npm install
npx cap sync android
npx cap open android
```

4. `android/app/build.gradle`의 `versionCode`와 `versionName`을 올립니다.
5. Android Studio에서 APK 또는 AAB를 만듭니다.

## 아이콘·권한 등 Android만 바꿀 때

`android` 폴더를 수정하고 새 APK/AAB를 만듭니다. 데이터 저장소와 웹 코드는 수정하지 않습니다.

## 이로치·도구 이미지

이미지 선택 기능은 `www` 코드에 포함됩니다. 기능을 바꿨다면 `npx cap sync android` 후
새 APK/AAB를 만들어야 합니다. 사용자가 고른 이로치 상태는 각 기기의 로컬 저장소에 남으며,
도구와 포켓몬 이미지는 처음 표시할 때 인터넷에서 받아온 뒤 캐시됩니다.

## 사용률 데이터

도감의 싱글·더블 채용률은 앱이 `championsbattledata.com` API에서 직접 확인하므로
GitHub 데이터 저장소에 복사하지 않습니다. 앱을 다시 빌드하지 않아도 최신 결과를
확인하며, 네트워크가 없을 때는 마지막으로 성공한 결과를 사용합니다. API 주소나
화면·적용 방식을 바꿀 때만 `www`를 수정하고 Android 앱을 다시 빌드합니다.

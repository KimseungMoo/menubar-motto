# MenubarMotto

macOS 상단 메뉴바에 한 줄 문구를 고정해 두는 초경량 네이티브 앱입니다. 외부 패키지나 App Store 설치 없이 기본 Swift/AppKit/SwiftUI 프레임워크만으로 빌드됩니다.

## 주요 기능

- **메뉴바 문구 고정**: Dock 아이콘 없이 상단 메뉴바에 문구 한 줄 표시 (`LSUIElement=true`)
- **원클릭 프리셋 전환**: 메뉴바 문구를 클릭해 등록한 프리셋 간 즉시 전환
- **전용 설정 화면 (`설정...` / `⌘,`)**
  - 현재 문구 실시간 편집 및 미리보기
  - 프리셋 목록 추가·삭제
  - 메뉴바 텍스트 스타일 조절 (글자 크기 11~16pt, 굵기 5단계, 최대 글자 수 말줄임)
  - 로그인 시 자동 실행(`LaunchAgent`) ON/OFF 토글

## 설치 및 실행

```bash
chmod +x install.sh uninstall.sh
./install.sh
```

`~/Applications/MenubarMotto.app`으로 빌드·설치되고 `~/Library/LaunchAgents/com.local.menubar-motto.plist`가 등록되어 즉시 실행됩니다.

## 제거

```bash
./uninstall.sh
```

<div align="center">

# MenubarMotto

**macOS 상단 메뉴 막대에 나만의 한 줄 좌우명·리마인더를 띄워 두는 초경량 네이티브 앱**

[![macOS](https://img.shields.io/badge/macOS%2013%2B-Homebrew%20지원-16263E?style=flat-square)](https://github.com/KimseungMoo/homebrew-tap)
[![Native Swift](https://img.shields.io/badge/Swift%20%2B%20SwiftUI-외부%20패키지%200개-F05138?style=flat-square)](#방법-2-스크립트-한-줄-소스-설치-git-없이)
[![Offline](https://img.shields.io/badge/Privacy-100%25%20오프라인-2E6B52?style=flat-square)](#보안-및-프라이버시)
[![English](https://img.shields.io/badge/Language-한국어%20%7C%20English-4B5563?style=flat-square)](#english-summary)

<br />

<img src="docs/images/menubar-preview.png" alt="macOS 메뉴 막대에 표시된 MenubarMotto" />

</div>

---

## 왜 MenubarMotto인가요?

하루 종일 컴퓨터 앞에서 일하다 보면 중요한 기준이나 다짐을 쉽게 잊곤 합니다. **MenubarMotto**는 외부 패키지 없이 macOS 기본 프레임워크(`Cocoa`, `SwiftUI`, `Combine`)만으로 만든 **초경량 메뉴 막대 앱**으로, Dock 아이콘 없이 상단 메뉴 막대에 한 줄 문구를 조용히 고정해 줍니다.

- **메뉴 막대에서 즉시 전환**: 문구를 클릭해 저장해 둔 프리셋을 클릭 한 번으로 바로 바꿀 수 있습니다.
- **실시간 미리보기와 스타일 조절**: 설정 창에서 문구를 입력하는 즉시 메뉴 막대에 반영되며 글자 크기(`11.0~16.0 pt`), 굵기(5단계), 최대 글자 수(`제한 없음` / `2~40자`)를 세밀하게 맞출 수 있습니다.
- **로그인 시 자동 실행**: macOS `LaunchAgent` 기반으로 재부팅 후에도 자동으로 메뉴 막대에 표시됩니다.
- **완전 오프라인·무의존성**: 네트워크 요청을 전혀 보내지 않으며, 문구와 설정은 이 Mac의 `UserDefaults`에만 저장됩니다.

---

## 화면 미리보기

<table>
  <tr>
    <td width="52%" valign="top">
      <strong>메뉴 막대 표시</strong><br />
      <sub>Dock 아이콘 없이 상단 메뉴 막대에 깔끔하게 고정, 클릭 시 프리셋 즉시 전환</sub>
      <br /><br />
      <img src="docs/images/menubar-preview.png" alt="MenubarMotto 메뉴 막대 표시" />
    </td>
    <td width="48%" valign="top">
      <strong>설정 창 (<code>⌘,</code>)</strong><br />
      <sub>실시간 문구 편집, 프리셋 추가·선택·삭제, 글자 크기·굵기·최대 글자 수, 로그인 자동 실행</sub>
      <br /><br />
      <img src="docs/images/settings.png" alt="MenubarMotto 설정 창" width="420" />
    </td>
  </tr>
</table>

### 주요 기능 요약

| 항목 | 지원 내용 |
| --- | --- |
| **메뉴 막대 클릭 메뉴** | 프리셋 목록 즉시 전환(활성 체크 표시) · `설정…` (`⌘,`) · `종료` (`⌘Q`) |
| **문구 및 프리셋 관리** | 실시간 편집·미리보기, 중복 방지 프리셋 추가(추가 즉시 활성화)·선택·삭제 |
| **텍스트 스타일** | 글자 크기 `11.0 ~ 16.0 pt` (`0.5 pt` 단위, 기본 `13.0 pt`) · 굵기 5단계(`얇게`~`굵게`) · 최대 글자 수 `0`(제한 없음) 또는 `2~40자` |
| **시스템 연동** | `로그인 시 자동 실행` 토글 (`~/Library/LaunchAgents/com.local.menubar-motto.plist`) |

---

## 가장 쉬운 설치 방법 (macOS 13+)

### 방법 1: Homebrew로 30초 설치 *(추천)*

빌드 도구 없이 유니버설(`Apple Silicon` + `Intel`) 앱을 바로 설치합니다. `brew trust KimseungMoo/tap`은 최초 1회만 실행하면 됩니다.

```bash
brew tap KimseungMoo/tap
brew trust KimseungMoo/tap
brew install --cask KimseungMoo/tap/menubar-motto
open -a MenubarMotto
```

> [!NOTE]
> 사전 빌드 앱은 ad-hoc 서명(미공증) 상태입니다. 처음 실행할 때 macOS Gatekeeper가 차단하면 **시스템 설정 > 개인정보 보호 및 보안** 하단에서 `확인 없이 열기`를 누른 뒤 다시 실행하세요.

- Homebrew 설치는 로그인 시 자동 실행을 자동으로 켜지 않습니다. 필요하면 `설정…`에서 **`로그인 시 자동 실행`**을 켜세요. (이전에 소스 설치로 `~/Applications/MenubarMotto.app`을 깔아 두었다면 먼저 삭제해 주세요.)
- 업데이트: `brew upgrade --cask KimseungMoo/tap/menubar-motto`
- 제거: `설정…`에서 로그인 시 자동 실행을 끄고 앱을 종료한 뒤 실행:
  ```bash
  brew uninstall --cask KimseungMoo/tap/menubar-motto
  ```

### 방법 2: 스크립트 한 줄 소스 설치 *(Git 없이)*

Xcode Command Line Tools(`xcode-select --install`)가 설치된 환경에서 소스 빌드, `~/Applications/MenubarMotto.app` 설치, 로그인 시 자동 실행 등록까지 한 번에 진행합니다.

```bash
curl -fL https://github.com/KimseungMoo/menubar-motto/archive/refs/heads/main.tar.gz | tar -xz \
  && cd menubar-motto-main \
  && bash install.sh
```

### 방법 3: Git 클론 후 설치

```bash
git clone https://github.com/KimseungMoo/menubar-motto.git
cd menubar-motto
bash install.sh
```

- 소스 설치 제거: `bash uninstall.sh` (`LaunchAgent` 해제, 실행 중인 앱 종료, 앱 번들 및 plist 삭제)
- 저장된 설정까지 완전 삭제:
  ```bash
  defaults delete com.local.menubar-motto
  ```

---

## 보안 및 프라이버시

- **100% 오프라인 동작**: 어떤 외부 네트워크 요청도 보내지 않습니다.
- **로컬 설정만 저장**: 현재 문구, 프리셋 목록, 텍스트 스타일은 로컬 `UserDefaults`(`com.local.menubar-motto`)에만 보관됩니다.

---

## English Summary

<details>
<summary>Click to view English overview &amp; quick install</summary>

**MenubarMotto** is a lightweight native macOS menu bar app (`Cocoa`, `SwiftUI`, `Combine`, zero third-party dependencies) that pins a single-line motto or reminder to your top menu bar with instant preset switching and live style controls.

> Note: In-app menu and settings labels are currently in Korean. Requires macOS 13 (Ventura) or later for the prebuilt release.

### Quick Install via Homebrew (Universal Binary)

```bash
brew tap KimseungMoo/tap
brew trust KimseungMoo/tap
brew install --cask KimseungMoo/tap/menubar-motto
open -a MenubarMotto
```

If macOS Gatekeeper blocks the first launch (ad-hoc signed), allow it in **System Settings > Privacy & Security** and open it again. Enable Launch at Login anytime inside Settings (`설정…`).

### Build from Source

```bash
git clone https://github.com/KimseungMoo/menubar-motto.git
cd menubar-motto
bash install.sh
```

- **Privacy**: Runs 100% offline with zero network calls; settings and presets are stored locally in `UserDefaults` (`com.local.menubar-motto`).

</details>

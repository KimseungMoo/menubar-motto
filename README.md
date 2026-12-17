<div align="center">

# MenubarMotto

**A lightweight native macOS menu bar app that pins your personal single-line motto or reminder to the top menu bar.**

[![macOS](https://img.shields.io/badge/macOS%2013%2B-Homebrew-16263E?style=flat-square)](https://github.com/KimseungMoo/homebrew-tap)
[![Native Swift](https://img.shields.io/badge/Swift%20%2B%20SwiftUI-Zero%20Dependencies-F05138?style=flat-square)](#option-2-one-line-source-install-no-git-required)
[![Offline](https://img.shields.io/badge/Privacy-100%25%20Offline-2E6B52?style=flat-square)](#privacy)
[![Korean](https://img.shields.io/badge/Language-English%20%7C%20한국어-4B5563?style=flat-square)](#한국어-요약)

<br />

<img src="docs/images/menubar-preview-en.png" alt="MenubarMotto in the macOS menu bar (English preview)" />

</div>

---

## Why MenubarMotto?

It is easy to lose sight of your guiding focus during a busy workday. **MenubarMotto** is built natively with macOS frameworks (`Cocoa`, `SwiftUI`, `Combine`) and **zero third-party dependencies**, quietly pinning a single-line motto to your menu bar without a Dock icon.

- **One-Click Preset Switching**: Click the menu bar text to switch between saved presets instantly.
- **Live Preview & Typography Controls**: Edit text in real time and tune font size (`11.0–16.0 pt`), weight (5 levels), and maximum character length (`Unlimited` or `2–40` chars).
- **Launch at Login**: Optional macOS `LaunchAgent` integration keeps your motto visible after every reboot.
- **100% Offline & Lightweight**: Makes zero network requests; all text, presets, and styles stay in local `UserDefaults`.

> Note: In-app menu and settings labels are currently in Korean (English screenshots below are localized previews; Korean UI screenshots are included in the [Korean section](#한국어-요약)).

---

## Screenshots

<table>
  <tr>
    <td width="52%" valign="top">
      <strong>Menu Bar Display</strong><br />
      <sub>Pinned cleanly in the top menu bar without a Dock icon; click to switch presets</sub>
      <br /><br />
      <img src="docs/images/menubar-preview-en.png" alt="MenubarMotto in the macOS menu bar (English preview)" />
    </td>
    <td width="48%" valign="top">
      <strong>Settings Window (<code>⌘,</code>)</strong><br />
      <sub>Real-time text editor, preset manager, font size &amp; weight, max length, and launch at login</sub>
      <br /><br />
      <img src="docs/images/settings-en.png" alt="MenubarMotto settings window (English preview)" width="420" />
    </td>
  </tr>
</table>

### Feature Overview

| Category | Details |
| --- | --- |
| **Menu Bar Dropdown** | Saved preset list with active checkmark · `Settings…` (`⌘,`) · `Quit` (`⌘Q`) |
| **Text & Presets** | Live editing with preview, duplicate-free preset creation (auto-activates), selection, and deletion |
| **Text Style** | Font size `11.0 – 16.0 pt` (`0.5 pt` steps, default `13.0 pt`) · 5 weights (`Light`–`Bold`) · Max length `0` (unlimited) or `2–40` chars |
| **System Integration** | `Launch at login` toggle (`~/Library/LaunchAgents/com.local.menubar-motto.plist`) |

---

## Quick Install (macOS 13+)

### Option 1: Install via Homebrew in 30 Seconds *(Recommended)*

Installs the prebuilt universal (`Apple Silicon` + `Intel`) app with no build tools required. `brew trust KimseungMoo/tap` is a one-time setup for this tap.

```bash
brew tap KimseungMoo/tap
brew trust KimseungMoo/tap
brew install --cask KimseungMoo/tap/menubar-motto
open -a MenubarMotto
```

> [!NOTE]
> The prebuilt app is ad-hoc signed and not notarized. If macOS Gatekeeper blocks the first launch, click **Open Anyway** in **System Settings > Privacy & Security** and open it again.

- Homebrew installation does **not** enable Launch at Login automatically. Enable **`로그인 시 자동 실행`** anytime inside Settings (`⌘,`). If you previously installed from source, remove `~/Applications/MenubarMotto.app` first.
- Upgrade: `brew upgrade --cask KimseungMoo/tap/menubar-motto`
- Uninstall: Turn off Launch at Login in Settings, quit the app, and run:
  ```bash
  brew uninstall --cask KimseungMoo/tap/menubar-motto
  ```

### Option 2: One-Line Source Install *(No Git Required)*

Requires Xcode Command Line Tools (`xcode-select --install`). Compiles from source, installs to `~/Applications/MenubarMotto.app`, and registers Launch at Login automatically.

```bash
curl -fL https://github.com/KimseungMoo/menubar-motto/archive/refs/heads/main.tar.gz | tar -xz \
  && cd menubar-motto-main \
  && bash install.sh
```

### Option 3: Install from Git Clone

```bash
git clone https://github.com/KimseungMoo/menubar-motto.git
cd menubar-motto
bash install.sh
```

- Uninstall source build: `bash uninstall.sh` (unloads the LaunchAgent, quits the app, and removes both the app bundle and plist)
- Remove saved preferences:
  ```bash
  defaults delete com.local.menubar-motto
  ```

---

## Privacy

- **100% Offline**: MenubarMotto makes no network requests.
- **Local Storage Only**: Your motto text, presets, and style settings are stored solely in local `UserDefaults` (`com.local.menubar-motto`).

---

## 한국어 요약

<details>
<summary>한국어 소개 및 빠른 설치 보기</summary>

**MenubarMotto**는 macOS 상단 메뉴 막대에 나만의 한 줄 좌우명이나 리마인더를 띄워 두는 초경량 네이티브 앱입니다. 외부 패키지 없이 기본 macOS 프레임워크(`Cocoa`, `SwiftUI`, `Combine`)만으로 동작하며, 클릭 한 번으로 프리셋을 전환하고 글자 크기·굵기·최대 글자 수·로그인 시 자동 실행을 설정할 수 있습니다.

### Homebrew 30초 설치 (유니버설 바이너리)

```bash
brew tap KimseungMoo/tap
brew trust KimseungMoo/tap
brew install --cask KimseungMoo/tap/menubar-motto
open -a MenubarMotto
```

처음 실행 시 macOS Gatekeeper 경고가 뜨면 **시스템 설정 > 개인정보 보호 및 보안**에서 `확인 없이 열기`를 누른 뒤 다시 실행하세요. 로그인 시 자동 실행은 `설정…` (`⌘,`)에서 켤 수 있습니다.

### 한국어 UI 화면 미리보기

<table>
  <tr>
    <td width="52%" valign="top"><img src="docs/images/menubar-preview.png" alt="MenubarMotto 메뉴 막대 표시 (한국어)" /></td>
    <td width="48%" valign="top"><img src="docs/images/settings.png" alt="MenubarMotto 설정 창 (한국어)" width="420" /></td>
  </tr>
</table>

</details>

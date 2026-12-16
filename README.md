# MenubarMotto

[English](#menubarmotto) | [한국어 가이드](#한국어-가이드)

A lightweight native macOS menu bar app that pins a single-line motto or reminder to the top menu bar. It builds directly from Swift source using built-in macOS frameworks (`Cocoa`, `SwiftUI`, `Combine`) with no third-party dependencies.

> Note: The in-app menu and settings labels are currently in Korean.

## Screenshots

**Menu bar**

<img src="docs/images/menubar-preview.png" alt="MenubarMotto in the macOS menu bar" />

**Settings window**

<img src="docs/images/settings.png" alt="MenubarMotto settings window" width="460" />

## Requirements

- macOS (macOS 13 or newer for the prebuilt release)
- Homebrew (for installing the prebuilt universal app without needing a source build)
- Xcode Command Line Tools (`swiftc`): required to build from source (`xcode-select --install`)

## Install and Run

### Homebrew (Recommended)

Installs the prebuilt universal app without needing a source build. Running `brew trust KimseungMoo/tap` is a one-time setup for this tap:

```bash
brew tap KimseungMoo/tap
brew trust KimseungMoo/tap
brew install --cask KimseungMoo/tap/menubar-motto
open -a MenubarMotto
```

> Note: The prebuilt app is ad-hoc signed and not notarized. On first launch, macOS Gatekeeper may block it; if so, allow it in **System Settings > Privacy & Security** and open it again.

Unlike the source install script (`install.sh`), Homebrew installation does not enable Launch at Login automatically. You can turn on `로그인 시 자동 실행` anytime in `설정...`. If you previously installed `MenubarMotto` from source, remove the older `~/Applications/MenubarMotto.app` before enabling Launch at Login for the Homebrew installation because `~/Applications/MenubarMotto.app` takes precedence.

### Build from Source (Alternative)

Requires Xcode Command Line Tools (`xcode-select --install`).

Downloads and extracts `menubar-motto-main` into the current directory without requiring Git:

```bash
curl -fL https://github.com/KimseungMoo/menubar-motto/archive/refs/heads/main.tar.gz | tar -xz
cd menubar-motto-main
bash install.sh
```

Alternative with `git clone`:

```bash
git clone https://github.com/KimseungMoo/menubar-motto.git
cd menubar-motto
bash install.sh
```

What `install.sh` does:
- Compiles `Sources/AppSettings.swift`, `Sources/SettingsView.swift`, and `Sources/main.swift` with `swiftc -O`.
- Installs the app bundle into your user Applications folder at `~/Applications/MenubarMotto.app` (`CFBundleIdentifier`: `com.local.menubar-motto`, `LSUIElement`: `true` so it runs without a Dock icon).
- Registers a LaunchAgent at `~/Library/LaunchAgents/com.local.menubar-motto.plist` (`RunAtLoad: true`, `KeepAlive: false`).
- Stops any existing instance, loads the LaunchAgent via `launchctl bootstrap`, and launches `MenubarMotto` immediately.

## Menu and Settings

Click the motto text in the menu bar to open the menu:
- **Presets**: Click any saved preset to switch the displayed text immediately (a checkmark marks the active preset). Default presets on first launch are `"오늘도 치열하게 살았는가"` and `"오늘도 치열하게 놀았는가"`.
- `설정...` (`⌘,`): Open the Settings window (`MenubarMotto 설정`). Closing the window keeps the app running in the menu bar. Standard text editing shortcuts (`⌘C`, `⌘V`, `⌘X`, `⌘A`) are enabled inside text fields.
- `종료` (`⌘Q`): Quit the app.

Available options in Settings (`설정...`):
- **현재 메뉴바 문구 (Current text)**: Edit the menu bar text in real time with a live preview. If the text is empty or whitespace only, `…` is shown.
- **프리셋 목록 (Presets)**: Add new presets (duplicates are ignored and newly added presets become active immediately), select a preset, or delete presets.
- **텍스트 스타일 (Text style)**:
  - `글자 크기` (Font size): `11.0 pt` to `16.0 pt` in `0.5 pt` steps (default `13.0 pt`).
  - `글자 굵기` (Font weight): `얇게` (Light), `보통` (Regular, default), `중간` (Medium), `약간 굵게` (Semibold), `굵게` (Bold).
  - `최대 글자 수` (Max length): `0` (`제한 없음`, default) or `2` to `40` characters in steps of 2; longer text is truncated with `…`.
- **시스템 (System)**:
  - `로그인 시 자동 실행` (Launch at login): Toggle creating or removing `~/Library/LaunchAgents/com.local.menubar-motto.plist`.

## Launch at Login

- Homebrew installation does **not** enable Launch at Login automatically. Open `설정...` and turn on `로그인 시 자동 실행` if you want `MenubarMotto` to start on login. If an older `~/Applications/MenubarMotto.app` exists from a previous source installation, remove it first because it takes precedence over the Homebrew installation.
- The source install script (`install.sh`) registers `~/Library/LaunchAgents/com.local.menubar-motto.plist` automatically so `MenubarMotto` starts on login.
- You can toggle `로그인 시 자동 실행` on or off at any time in `설정...`. When turned on, the LaunchAgent points to `~/Applications/MenubarMotto.app/Contents/MacOS/MenubarMotto` if present, and otherwise uses the current executable path.

## Quit and Uninstall

- **Quit**: Click the menu bar text and select `종료` (`⌘Q`). Because `KeepAlive` is `false`, the app stays closed until you start it again or log back in (if the LaunchAgent is enabled).
- **Uninstall**:
  - If installed via Homebrew, turn off `로그인 시 자동 실행` in `설정...` (if enabled), quit `MenubarMotto`, and run:
    ```bash
    brew uninstall --cask KimseungMoo/tap/menubar-motto
    ```
  - If installed from source:
    ```bash
    bash uninstall.sh
    ```
    `uninstall.sh` unloads the LaunchAgent with `launchctl bootout`, terminates `MenubarMotto`, and removes both `~/Applications/MenubarMotto.app` and `~/Library/LaunchAgents/com.local.menubar-motto.plist`.
- Optionally remove saved preferences:
  ```bash
  defaults delete com.local.menubar-motto
  ```

## Privacy

- MenubarMotto runs completely offline and makes no network requests.
- Your current text, presets, and style settings are stored only in local `UserDefaults` (`com.local.menubar-motto`).

---

## 한국어 가이드

macOS 상단 메뉴 막대에 한 줄 문구를 고정해 두는 초경량 네이티브 앱입니다. 외부 패키지 없이 기본 macOS 프레임워크(`Cocoa`, `SwiftUI`, `Combine`)만으로 빌드됩니다.

### 미리보기

**메뉴 막대**

<img src="docs/images/menubar-preview.png" alt="macOS 메뉴 막대에 표시된 MenubarMotto" />

**설정 창**

<img src="docs/images/settings.png" alt="MenubarMotto 설정 창" width="460" />

### 요구 사항

- macOS (사전 빌드 릴리스는 macOS 13 이상 필요)
- Homebrew (소스 빌드 없이 사전 빌드된 유니버설 앱 설치용)
- Xcode Command Line Tools (`swiftc`): 소스에서 직접 빌드할 때 필요 (`xcode-select --install`)

### 설치 및 실행

#### Homebrew로 설치 (권장)

소스 빌드 없이 사전 빌드된 유니버설 앱을 설치합니다. `brew trust KimseungMoo/tap`은 이 탭에 대해 처음 한 번만 설정하면 됩니다.

```bash
brew tap KimseungMoo/tap
brew trust KimseungMoo/tap
brew install --cask KimseungMoo/tap/menubar-motto
open -a MenubarMotto
```

> 안내: 사전 빌드 앱은 임시(ad-hoc) 서명되어 있으며 Apple 공증(notarization)을 받지 않았습니다. 최초 실행 시 macOS Gatekeeper 경고가 뜨면 **시스템 설정 > 개인정보 보호 및 보안**에서 실행을 허용한 뒤 다시 열어 주세요.

소스 설치 스크립트(`install.sh`)와 달리 Homebrew 설치는 로그인 자동 실행을 자동으로 켜지 않습니다. 필요하면 `설정...`에서 `로그인 시 자동 실행`을 켤 수 있습니다. 이전에 소스 설치로 만든 `~/Applications/MenubarMotto.app`이 남아 있으면 해당 경로가 우선 적용되므로, Homebrew 설치에서 로그인 자동 실행을 켜기 전에 기존 `~/Applications/MenubarMotto.app`을 먼저 삭제해 주세요.

#### 소스에서 빌드 (대안)

Xcode Command Line Tools(`xcode-select --install`)가 필요합니다.

Git 없이 현재 폴더에 `menubar-motto-main`을 내려받아 압축을 풀고 설치합니다.

```bash
curl -fL https://github.com/KimseungMoo/menubar-motto/archive/refs/heads/main.tar.gz | tar -xz
cd menubar-motto-main
bash install.sh
```

`git clone`을 사용하는 경우:

```bash
git clone https://github.com/KimseungMoo/menubar-motto.git
cd menubar-motto
bash install.sh
```

`install.sh` 동작 내용:
- `Sources/AppSettings.swift`, `Sources/SettingsView.swift`, `Sources/main.swift`를 `swiftc -O`로 컴파일합니다.
- 사용자 Applications 폴더(`~/Applications/MenubarMotto.app`)에 앱 번들을 설치합니다 (`CFBundleIdentifier`: `com.local.menubar-motto`, `LSUIElement`: `true`로 Dock 아이콘 없이 실행).
- `~/Library/LaunchAgents/com.local.menubar-motto.plist` LaunchAgent를 등록합니다 (`RunAtLoad: true`, `KeepAlive: false`).
- 기존 실행 중인 프로세스를 정리한 뒤 `launchctl bootstrap`으로 LaunchAgent를 등록하고 앱을 즉시 실행합니다.

### 메뉴 및 설정 사용법

메뉴 막대에 표시된 문구를 클릭하면 다음 메뉴가 열립니다.
- **프리셋 목록**: 등록한 프리셋을 클릭해 메뉴 막대 문구를 즉시 전환합니다(현재 문구와 일치하는 항목에 체크 표시). 최초 실행 기본 프리셋은 `"오늘도 치열하게 살았는가"`, `"오늘도 치열하게 놀았는가"`입니다.
- `설정...` (`⌘,`): `MenubarMotto 설정` 창을 엽니다. 설정 창을 닫아도 앱은 메뉴 막대에서 계속 실행되며, 입력창에서 기본 편집 단축키(`⌘C`, `⌘V`, `⌘X`, `⌘A`)를 사용할 수 있습니다.
- `종료` (`⌘Q`): 앱을 종료합니다.

`설정...` 창에서 조절할 수 있는 항목:
- **현재 메뉴바 문구**: 문구를 실시간으로 편집하고 미리보기를 확인합니다. 공백만 있거나 비어 있으면 `…`으로 표시됩니다.
- **프리셋 목록**: 새 프리셋 추가(중복은 추가되지 않으며, 추가 시 즉시 현재 문구로 적용), 클릭해 전환, 휴지통 아이콘으로 삭제할 수 있습니다.
- **텍스트 스타일**:
  - `글자 크기`: `11.0 pt` ~ `16.0 pt` (`0.5 pt` 단위, 기본값 `13.0 pt`)
  - `글자 굵기`: `얇게`, `보통` (기본값), `중간`, `약간 굵게`, `굵게`
  - `최대 글자 수`: `제한 없음`(`0`, 기본값) 또는 `2자` ~ `40자` (`2자` 단위), 초과 시 말줄임표(`…`) 표시
- **시스템**:
  - `로그인 시 자동 실행`: `~/Library/LaunchAgents/com.local.menubar-motto.plist` 파일 생성/삭제 토글

### 로그인 자동 실행

- Homebrew로 설치한 경우에는 로그인 자동 실행이 자동으로 켜지지 않습니다. 로그인 시 자동 실행하려면 `설정...`에서 `로그인 시 자동 실행`을 켜 주세요. 이전에 소스 설치로 만든 `~/Applications/MenubarMotto.app`이 남아 있으면 우선 적용되므로, 로그인 자동 실행을 켜기 전에 기존 앱을 먼저 삭제해야 합니다.
- 소스 설치 스크립트(`install.sh`)를 사용한 경우에는 `~/Library/LaunchAgents/com.local.menubar-motto.plist`가 자동 등록되어 로그인 시 실행됩니다.
- `설정...` 창의 `로그인 시 자동 실행` 토글로 언제든 켜거나 끌 수 있습니다. 켤 때는 `~/Applications/MenubarMotto.app/Contents/MacOS/MenubarMotto` 경로가 있으면 해당 경로를 우선 등록하고, 없을 때만 현재 실행 파일 경로를 등록합니다.

### 종료 및 제거

- **종료**: 메뉴 막대 문구를 클릭해 `종료` (`⌘Q`)를 선택합니다. `KeepAlive`가 `false`이므로 다시 실행하거나(또는 자동 실행이 켜진 상태에서 재로그인하기 전까지) 종료 상태가 유지됩니다.
- **제거**:
  - Homebrew로 설치한 경우 `설정...`에서 `로그인 시 자동 실행`을 먼저 끄고(켜 둔 경우) 앱을 종료한 뒤 아래 명령을 실행합니다.
    ```bash
    brew uninstall --cask KimseungMoo/tap/menubar-motto
    ```
  - 소스에서 설치한 경우:
    ```bash
    bash uninstall.sh
    ```
    `uninstall.sh`는 `launchctl bootout`으로 LaunchAgent를 해제하고 실행 중인 `MenubarMotto`를 종료한 뒤, `~/Applications/MenubarMotto.app`과 `~/Library/LaunchAgents/com.local.menubar-motto.plist`를 삭제합니다.
- 저장된 설정까지 지우려면 아래 명령을 추가로 실행합니다.
  ```bash
  defaults delete com.local.menubar-motto
  ```

### 개인정보

- 네트워크 요청 없이 완전히 로컬에서만 동작합니다.
- 현재 문구, 프리셋, 텍스트 스타일 설정은 로컬 `UserDefaults` (`com.local.menubar-motto`)에만 저장됩니다.

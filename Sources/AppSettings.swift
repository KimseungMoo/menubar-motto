import Cocoa
import Combine

enum MottoFontWeight: String, CaseIterable, Identifiable {
    case light = "얇게"
    case regular = "보통"
    case medium = "중간"
    case semibold = "약간 굵게"
    case bold = "굵게"

    var id: String { rawValue }

    var nsWeight: NSFont.Weight {
        switch self {
        case .light: return .light
        case .regular: return .regular
        case .medium: return .medium
        case .semibold: return .semibold
        case .bold: return .bold
        }
    }
}

final class AppSettings: ObservableObject {
    static let shared = AppSettings()

    private let defaults = UserDefaults.standard
    private let textKey = "MenubarMottoText"
    private let presetsKey = "MenubarMottoPresets"
    private let fontSizeKey = "MenubarMottoFontSize"
    private let fontWeightKey = "MenubarMottoFontWeight"
    private let maxLengthKey = "MenubarMottoMaxLength"

    static let defaultPresets = [
        "오늘도 치열하게 살았는가",
        "오늘도 치열하게 놀았는가"
    ]

    static let launchAgentLabel = "com.local.menubar-motto"
    static var launchAgentURL: URL {
        FileManager.default.homeDirectoryForCurrentUser
            .appendingPathComponent("Library/LaunchAgents/\(launchAgentLabel).plist")
    }
    static var installedBinaryPath: String {
        FileManager.default.homeDirectoryForCurrentUser
            .appendingPathComponent("Applications/MenubarMotto.app/Contents/MacOS/MenubarMotto")
            .path
    }

    @Published var currentText: String {
        didSet { defaults.set(currentText, forKey: textKey) }
    }

    @Published var presets: [String] {
        didSet { defaults.set(presets, forKey: presetsKey) }
    }

    @Published var fontSize: Double {
        didSet { defaults.set(fontSize, forKey: fontSizeKey) }
    }

    @Published var fontWeight: MottoFontWeight {
        didSet { defaults.set(fontWeight.rawValue, forKey: fontWeightKey) }
    }

    /// 0 means unlimited
    @Published var maxLength: Int {
        didSet { defaults.set(maxLength, forKey: maxLengthKey) }
    }

    private var isSyncingLaunchAtLogin = false

    @Published var launchAtLogin: Bool {
        didSet {
            if !isSyncingLaunchAtLogin && launchAtLogin != oldValue {
                applyLaunchAtLogin(launchAtLogin)
            }
        }
    }

    @Published var launchAgentError: String?

    private init() {
        let resolvedPresets: [String]
        if defaults.object(forKey: presetsKey) != nil {
            resolvedPresets = defaults.stringArray(forKey: presetsKey) ?? []
        } else {
            resolvedPresets = Self.defaultPresets
        }
        self.presets = resolvedPresets

        let savedText = defaults.string(forKey: textKey)
        self.currentText = (savedText?.isEmpty == false)
            ? savedText!
            : (resolvedPresets.first ?? Self.defaultPresets[0])

        let savedSize = defaults.double(forKey: fontSizeKey)
        self.fontSize = (savedSize >= 10 && savedSize <= 18) ? savedSize : 13.0

        let savedWeightRaw = defaults.string(forKey: fontWeightKey) ?? MottoFontWeight.regular.rawValue
        self.fontWeight = MottoFontWeight(rawValue: savedWeightRaw) ?? .regular

        let savedMax = defaults.integer(forKey: maxLengthKey)
        self.maxLength = (savedMax >= 0 && savedMax <= 60) ? savedMax : 0

        self.launchAtLogin = FileManager.default.fileExists(atPath: Self.launchAgentURL.path)
    }

    var displayText: String {
        let trimmed = currentText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return "…" }
        if maxLength > 0 && trimmed.count > maxLength {
            return String(trimmed.prefix(maxLength)) + "…"
        }
        return trimmed
    }

    func addPreset(_ raw: String) {
        let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        if !presets.contains(trimmed) {
            presets.append(trimmed)
        }
        currentText = trimmed
    }

    func removePreset(_ item: String) {
        presets.removeAll { $0 == item }
    }

    private func applyLaunchAtLogin(_ enabled: Bool) {
        launchAgentError = nil
        let url = Self.launchAgentURL
        let fm = FileManager.default

        if enabled {
            let binaryPath = fm.isExecutableFile(atPath: Self.installedBinaryPath)
                ? Self.installedBinaryPath
                : (Bundle.main.executablePath ?? Self.installedBinaryPath)

            let plist: [String: Any] = [
                "Label": Self.launchAgentLabel,
                "ProgramArguments": [binaryPath],
                "RunAtLoad": true,
                "KeepAlive": false
            ]
            do {
                try fm.createDirectory(
                    at: url.deletingLastPathComponent(),
                    withIntermediateDirectories: true
                )
                let data = try PropertyListSerialization.data(
                    fromPropertyList: plist,
                    format: .xml,
                    options: 0
                )
                try data.write(to: url, options: .atomic)
            } catch {
                launchAgentError = "자동 실행 등록 실패: \(error.localizedDescription)"
                syncLaunchAtLoginState(fm.fileExists(atPath: url.path))
            }
        } else {
            if fm.fileExists(atPath: url.path) {
                do {
                    try fm.removeItem(at: url)
                } catch {
                    launchAgentError = "자동 실행 해제 실패: \(error.localizedDescription)"
                    syncLaunchAtLoginState(fm.fileExists(atPath: url.path))
                }
            }
        }
    }

    private func syncLaunchAtLoginState(_ actual: Bool) {
        isSyncingLaunchAtLogin = true
        launchAtLogin = actual
        isSyncingLaunchAtLogin = false
    }
}

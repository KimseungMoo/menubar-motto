import Cocoa
import Combine
import SwiftUI

final class AppDelegate: NSObject, NSApplicationDelegate, NSWindowDelegate {
    private var statusItem: NSStatusItem!
    private var settingsWindow: NSWindow?
    private var cancellables = Set<AnyCancellable>()
    private let settings = AppSettings.shared

    func applicationDidFinishLaunching(_ notification: Notification) {
        setupEditMenu()
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        bindSettings()
        updateStatusTitle()
        rebuildMenu()
    }

    private func bindSettings() {
        settings.objectWillChange
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                DispatchQueue.main.async {
                    self?.updateStatusTitle()
                    self?.rebuildMenu()
                }
            }
            .store(in: &cancellables)
    }

    private func updateStatusTitle() {
        guard let button = statusItem.button else { return }
        let font = NSFont.systemFont(
            ofSize: CGFloat(settings.fontSize),
            weight: settings.fontWeight.nsWeight
        )
        let attributes: [NSAttributedString.Key: Any] = [
            .font: font
        ]
        button.attributedTitle = NSAttributedString(
            string: settings.displayText,
            attributes: attributes
        )
    }

    private func rebuildMenu() {
        let menu = NSMenu()

        for preset in settings.presets {
            let item = NSMenuItem(
                title: preset,
                action: #selector(selectPreset(_:)),
                keyEquivalent: ""
            )
            item.target = self
            item.state = (settings.currentText == preset) ? .on : .off
            menu.addItem(item)
        }

        if !settings.presets.isEmpty {
            menu.addItem(.separator())
        }

        let settingsItem = NSMenuItem(
            title: "설정...",
            action: #selector(openSettings),
            keyEquivalent: ","
        )
        settingsItem.target = self
        menu.addItem(settingsItem)

        menu.addItem(.separator())

        let quitItem = NSMenuItem(
            title: "종료",
            action: #selector(quitApp),
            keyEquivalent: "q"
        )
        quitItem.target = self
        menu.addItem(quitItem)

        statusItem.menu = menu
    }

    @objc private func selectPreset(_ sender: NSMenuItem) {
        settings.currentText = sender.title
    }

    @objc private func openSettings() {
        if settingsWindow == nil {
            let hostingController = NSHostingController(
                rootView: SettingsView(settings: settings)
            )
            let window = NSWindow(contentViewController: hostingController)
            window.title = "MenubarMotto 설정"
            window.styleMask = [.titled, .closable]
            window.isReleasedWhenClosed = false
            window.delegate = self
            let fitting = hostingController.view.fittingSize
            window.setContentSize(NSSize(width: max(460, fitting.width), height: fitting.height))
            window.center()
            settingsWindow = window
        }

        NSApp.activate(ignoringOtherApps: true)
        settingsWindow?.makeKeyAndOrderFront(nil)
    }

    func windowWillClose(_ notification: Notification) {
        // Keep running in menu bar when settings window closes
    }

    @objc private func quitApp() {
        NSApp.terminate(nil)
    }

    /// Enable standard Cmd+C/V/X/A shortcuts inside TextFields for LSUIElement apps
    private func setupEditMenu() {
        let mainMenu = NSMenu()
        let editMenuItem = NSMenuItem()
        let editMenu = NSMenu(title: "Edit")
        editMenu.addItem(withTitle: "Cut", action: #selector(NSText.cut(_:)), keyEquivalent: "x")
        editMenu.addItem(withTitle: "Copy", action: #selector(NSText.copy(_:)), keyEquivalent: "c")
        editMenu.addItem(withTitle: "Paste", action: #selector(NSText.paste(_:)), keyEquivalent: "v")
        editMenu.addItem(withTitle: "Select All", action: #selector(NSText.selectAll(_:)), keyEquivalent: "a")
        editMenuItem.submenu = editMenu
        mainMenu.addItem(editMenuItem)
        NSApp.mainMenu = mainMenu
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()

import SwiftUI

struct SettingsView: View {
    @ObservedObject var settings: AppSettings
    @State private var newPresetText: String = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // 현재 문구 실시간 편집
            GroupBox("현재 메뉴바 문구") {
                VStack(alignment: .leading, spacing: 8) {
                    TextField("메뉴바에 고정할 문구를 입력하세요", text: $settings.currentText)
                        .textFieldStyle(.roundedBorder)

                    HStack {
                        Text("미리보기:")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text(settings.displayText)
                            .font(previewFont)
                            .lineLimit(1)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Color.primary.opacity(0.08))
                            .cornerRadius(5)
                        Spacer()
                    }
                }
                .padding(6)
            }

            // 프리셋 목록 관리
            GroupBox("프리셋 목록") {
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 8) {
                        TextField("새 프리셋 문구 추가...", text: $newPresetText)
                            .textFieldStyle(.roundedBorder)
                            .onSubmit { addNewPreset() }
                        Button("추가") { addNewPreset() }
                            .disabled(newPresetText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    }

                    if settings.presets.isEmpty {
                        Text("등록된 프리셋이 없습니다.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .padding(.vertical, 4)
                    } else {
                        ScrollView {
                            VStack(spacing: 4) {
                                ForEach(settings.presets, id: \.self) { preset in
                                    HStack(spacing: 8) {
                                        Button(action: { settings.currentText = preset }) {
                                            HStack(spacing: 6) {
                                                Image(systemName: settings.currentText == preset ? "checkmark.circle.fill" : "circle")
                                                    .foregroundColor(settings.currentText == preset ? .accentColor : .secondary)
                                                Text(preset)
                                                    .foregroundColor(.primary)
                                                    .lineLimit(1)
                                                Spacer()
                                            }
                                            .contentShape(Rectangle())
                                        }
                                        .buttonStyle(.plain)

                                        Button(action: { settings.removePreset(preset) }) {
                                            Image(systemName: "trash")
                                                .foregroundColor(.secondary)
                                        }
                                        .buttonStyle(.plain)
                                        .help("프리셋 삭제")
                                    }
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 4)
                                    .background(
                                        settings.currentText == preset
                                            ? Color.accentColor.opacity(0.1)
                                            : Color.clear
                                    )
                                    .cornerRadius(6)
                                }
                            }
                        }
                        .frame(height: min(CGFloat(settings.presets.count) * 34 + 6, 130))
                    }
                }
                .padding(6)
            }

            // 메뉴바 텍스트 스타일
            GroupBox("텍스트 스타일") {
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("글자 크기")
                            .frame(width: 80, alignment: .leading)
                        Slider(value: $settings.fontSize, in: 11...16, step: 0.5)
                        Text(String(format: "%.1f pt", settings.fontSize))
                            .monospacedDigit()
                            .frame(width: 48, alignment: .trailing)
                    }

                    HStack {
                        Text("글자 굵기")
                            .frame(width: 80, alignment: .leading)
                        Picker("", selection: $settings.fontWeight) {
                            ForEach(MottoFontWeight.allCases) { weight in
                                Text(weight.rawValue).tag(weight)
                            }
                        }
                        .labelsHidden()
                        .pickerStyle(.menu)
                        .frame(width: 140, alignment: .leading)
                        Spacer()
                    }

                    HStack {
                        Text("최대 글자 수")
                            .frame(width: 80, alignment: .leading)
                        Stepper(
                            value: $settings.maxLength,
                            in: 0...40,
                            step: 2
                        ) {
                            Text(settings.maxLength == 0 ? "제한 없음" : "\(settings.maxLength)자")
                                .monospacedDigit()
                        }
                        Spacer()
                    }
                }
                .padding(6)
            }

            // 시스템 설정
            GroupBox("시스템") {
                VStack(alignment: .leading, spacing: 6) {
                    Toggle("로그인 시 자동 실행", isOn: $settings.launchAtLogin)
                    if let error = settings.launchAgentError {
                        Text(error)
                            .font(.caption)
                            .foregroundColor(.red)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(6)
            }
        }
        .padding(18)
        .frame(width: 460)
        .fixedSize(horizontal: false, vertical: true)
    }

    private var previewFont: Font {
        let nsFont = NSFont.systemFont(ofSize: CGFloat(settings.fontSize), weight: settings.fontWeight.nsWeight)
        return Font(nsFont)
    }

    private func addNewPreset() {
        let trimmed = newPresetText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        settings.addPreset(trimmed)
        newPresetText = ""
    }
}

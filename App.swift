import AppKit

final class Backdrop: NSView {
    override func draw(_ dirtyRect: NSRect) {
        let gradient = NSGradient(colors: [
            NSColor(srgbRed: 0.04, green: 0.07, blue: 0.15, alpha: 1),
            NSColor(srgbRed: 0.16, green: 0.09, blue: 0.29, alpha: 1),
            NSColor(srgbRed: 0.08, green: 0.20, blue: 0.29, alpha: 1)
        ])
        gradient?.draw(in: bounds, angle: -37)
    }
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var window: NSWindow!
    private let xField = NSTextField(string: "")
    private let yField = NSTextField(string: "")
    private let status = NSTextField(wrappingLabelWithString:
        "Enter screen coordinates in points. You have three seconds to bring the target window into view.")

    func applicationDidFinishLaunching(_ notification: Notification) {
        window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 600, height: 570),
            styleMask: [.titled, .closable, .miniaturizable, .fullSizeContentView],
            backing: .buffered, defer: false)
        window.title = "UI Interaction"
        window.titleVisibility = .hidden
        window.titlebarAppearsTransparent = true
        window.appearance = NSAppearance(named: .darkAqua)
        window.center()

        let mint = NSColor(srgbRed: 0.44, green: 0.96, blue: 0.82, alpha: 1)
        let muted = NSColor(srgbRed: 0.73, green: 0.79, blue: 0.89, alpha: 1)
        let icon = NSImageView()
        icon.image = NSImage(systemSymbolName: "cursorarrow.rays", accessibilityDescription: nil)?
            .withSymbolConfiguration(.init(pointSize: 28, weight: .medium))
        icon.contentTintColor = mint
        let title = NSTextField(labelWithString: "UI Interaction")
        title.font = .systemFont(ofSize: 44, weight: .bold)
        title.textColor = .white
        let subtitle = NSTextField(labelWithString: "Claude Code için macOS tıklama aracı")
        subtitle.font = .systemFont(ofSize: 15, weight: .medium)
        subtitle.textColor = muted

        let coordinates = NSStackView(views: [
            coordinateInput("X koordinatı", field: xField),
            coordinateInput("Y koordinatı", field: yField)
        ])
        coordinates.spacing = 16
        coordinates.distribution = .fillEqually

        let check = NSButton(title: "İzni Kontrol Et", target: self, action: #selector(checkPermission))
        let click = NSButton(title: "3 Saniye Sonra Tıkla", target: self, action: #selector(scheduleClick))
        click.bezelColor = mint
        click.keyEquivalent = "\r"
        let actions = NSStackView(views: [click, check])
        actions.spacing = 12

        status.stringValue = "Koordinatları gir. Tıklama öncesinde hedef pencereyi öne almak için üç saniyen var."
        status.font = .systemFont(ofSize: 13)
        status.textColor = muted
        status.maximumNumberOfLines = 2

        let panel = NSView()
        panel.wantsLayer = true
        panel.layer?.backgroundColor = NSColor.white.withAlphaComponent(0.08).cgColor
        panel.layer?.borderColor = NSColor.white.withAlphaComponent(0.17).cgColor
        panel.layer?.borderWidth = 1
        panel.layer?.cornerRadius = 20
        let controls = NSStackView(views: [coordinates, actions, status])
        controls.orientation = .vertical
        controls.alignment = .leading
        controls.spacing = 15
        controls.translatesAutoresizingMaskIntoConstraints = false
        panel.addSubview(controls)

        let guideTitle = NSTextField(labelWithString: "Claude Code’da kullan")
        guideTitle.font = .systemFont(ofSize: 17, weight: .semibold)
        guideTitle.textColor = .white
        let guide = NSStackView(views: [
            guideTitle,
            guideStep("1", "Proje klasöründe `sh install.sh` çalıştır.", accent: mint, text: muted),
            guideStep("2", "Terminal için macOS Erişilebilirlik iznini etkinleştir.", accent: mint, text: muted),
            guideStep("3", "Claude Code’da `/ui-interaction` komutunu görevle çağır.", accent: mint, text: muted)
        ])
        guide.orientation = .vertical
        guide.alignment = .leading
        guide.spacing = 8

        let credit = NSTextField(labelWithString: "nexsusllm.com sitesinin bünyesinde yapılmıştır")
        credit.font = .systemFont(ofSize: 13, weight: .medium)
        credit.textColor = mint

        let content = NSStackView(views: [icon, title, subtitle, panel, guide, credit])
        content.orientation = .vertical
        content.alignment = .leading
        content.spacing = 8
        content.setCustomSpacing(23, after: subtitle)
        content.setCustomSpacing(20, after: panel)
        content.setCustomSpacing(20, after: guide)
        content.translatesAutoresizingMaskIntoConstraints = false
        let container = Backdrop()
        container.addSubview(content)
        NSLayoutConstraint.activate([
            content.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 32),
            content.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -32),
            content.topAnchor.constraint(equalTo: container.topAnchor, constant: 42),
            panel.widthAnchor.constraint(equalTo: content.widthAnchor),
            controls.leadingAnchor.constraint(equalTo: panel.leadingAnchor, constant: 20),
            controls.trailingAnchor.constraint(equalTo: panel.trailingAnchor, constant: -20),
            controls.topAnchor.constraint(equalTo: panel.topAnchor, constant: 18),
            controls.bottomAnchor.constraint(equalTo: panel.bottomAnchor, constant: -18),
            coordinates.widthAnchor.constraint(equalTo: controls.widthAnchor),
            status.widthAnchor.constraint(equalTo: controls.widthAnchor),
            status.heightAnchor.constraint(greaterThanOrEqualToConstant: 32)
        ])
        window.contentView = container
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }

    private func guideStep(_ number: String, _ instruction: String, accent: NSColor, text: NSColor) -> NSStackView {
        let index = NSTextField(labelWithString: number)
        index.font = .monospacedDigitSystemFont(ofSize: 13, weight: .semibold)
        index.textColor = accent
        let label = NSTextField(labelWithString: instruction)
        label.font = .systemFont(ofSize: 13)
        label.textColor = text
        let row = NSStackView(views: [index, label])
        row.spacing = 10
        return row
    }

    private func coordinateInput(_ label: String, field: NSTextField) -> NSStackView {
        let heading = NSTextField(labelWithString: label)
        heading.font = .systemFont(ofSize: 12, weight: .semibold)
        field.placeholderString = "0"
        field.font = .monospacedDigitSystemFont(ofSize: 19, weight: .medium)
        let stack = NSStackView(views: [heading, field])
        stack.orientation = .vertical
        stack.alignment = .leading
        stack.spacing = 6
        field.widthAnchor.constraint(equalTo: stack.widthAnchor).isActive = true
        field.heightAnchor.constraint(greaterThanOrEqualToConstant: 34).isActive = true
        return stack
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }

    @objc private func checkPermission() {
        runHelper(["--check"])
    }

    @objc private func scheduleClick(_ sender: NSButton) {
        let coordinates = [xField.stringValue, yField.stringValue]
        guard coordinates.allSatisfy({ Double($0)?.isFinite == true }) else {
            status.stringValue = "Geçerli X ve Y koordinatları gir."
            return
        }
        sender.isEnabled = false
        countDown(from: 3, coordinates: coordinates, button: sender)
    }

    private func countDown(from seconds: Int, coordinates: [String], button: NSButton) {
        guard seconds > 0 else {
            runHelper(coordinates)
            button.isEnabled = true
            button.title = "3 Saniye Sonra Tıkla"
            return
        }
        button.title = "Tıklamaya \(seconds) sn"
        status.stringValue = "Hedef pencereyi öne al. İptal etmek için uygulamayı kapat."
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [weak self, weak button] in
            guard let button else { return }
            self?.countDown(from: seconds - 1, coordinates: coordinates, button: button)
        }
    }

    private func runHelper(_ arguments: [String]) {
        guard let executable = Bundle.main.url(forAuxiliaryExecutable: "ui-click") else {
            status.stringValue = "Tıklama yardımcısı bulunamadı."
            return
        }
        let process = Process()
        let output = Pipe()
        process.executableURL = executable
        process.arguments = arguments
        process.standardOutput = output
        process.standardError = output
        do {
            try process.run()
            let data = output.fileHandleForReading.readDataToEndOfFile()
            process.waitUntilExit()
            let message = String(decoding: data, as: UTF8.self)
                .trimmingCharacters(in: .whitespacesAndNewlines)
            switch process.terminationStatus {
            case 0:
                status.stringValue = arguments == ["--check"]
                    ? "Erişilebilirlik izni etkin."
                    : "Tıklama gönderildi. Sonucu hedef pencerede kontrol et."
            case 2:
                status.stringValue = "Bu koordinat etkin ekranların dışında."
            case 3:
                status.stringValue = "Sistem Ayarları → Gizlilik ve Güvenlik → Erişilebilirlik bölümünden izin ver."
            default:
                status.stringValue = message
            }
        } catch {
            status.stringValue = error.localizedDescription
        }
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.regular)
app.run()

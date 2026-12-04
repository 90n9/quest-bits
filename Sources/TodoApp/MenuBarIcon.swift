import AppKit

/// The menu-bar item's image: the QuestBits logo (the app icon's quest scroll with its
/// check mark, drawn as a line glyph) and nothing else. The counts live in the dropdown.
/// As a template image it follows the menu bar's light or dark look.
enum MenuBarIcon {
    private static let height: CGFloat = 18
    private static let logoWidth: CGFloat = 15

    static let image: NSImage = {
        let image = NSImage(size: NSSize(width: logoWidth, height: height), flipped: false) { _ in
            drawLogo(at: 0)
            return true
        }
        image.isTemplate = true
        return image
    }()

    /// A scroll: rolled top and bottom, the sheet between them, a check mark on the sheet.
    private static func drawLogo(at x: CGFloat) {
        NSColor.black.set()
        let line: CGFloat = 1.3
        // Rolls, wider than the sheet.
        for y in [1.5, 13.5] as [CGFloat] {
            let roll = NSBezierPath(roundedRect: NSRect(x: x + 0.75, y: y, width: logoWidth - 1.5, height: 3),
                                    xRadius: 1.5, yRadius: 1.5)
            roll.lineWidth = line
            roll.stroke()
        }
        // The sheet's sides.
        let sides = NSBezierPath()
        sides.move(to: NSPoint(x: x + 2.5, y: 4.5)); sides.line(to: NSPoint(x: x + 2.5, y: 13.5))
        sides.move(to: NSPoint(x: x + logoWidth - 2.5, y: 4.5)); sides.line(to: NSPoint(x: x + logoWidth - 2.5, y: 13.5))
        sides.lineWidth = line
        sides.stroke()
        // The check mark.
        let check = NSBezierPath()
        check.move(to: NSPoint(x: x + 4.6, y: 9.2))
        check.line(to: NSPoint(x: x + 6.6, y: 7.0))
        check.line(to: NSPoint(x: x + 10.6, y: 11.4))
        check.lineWidth = 1.8
        check.lineCapStyle = .round
        check.lineJoinStyle = .round
        check.stroke()
    }
}

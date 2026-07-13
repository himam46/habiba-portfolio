import CoreText
import CoreGraphics
import Foundation

struct LetterConfig: Codable {
    let id: String
    let char: String
    let left: Double
    let top: Double
    let rotate: Double
}

let letterConfigs: [LetterConfig] = [
    .init(id: "H", char: "H", left: 75.69, top: 205.92, rotate: -22.33),
    .init(id: "a", char: "a", left: 125.29, top: 191.15, rotate: -18.52),
    .init(id: "b", char: "b", left: 157.79, top: 181.7, rotate: -16.2),
    .init(id: "i", char: "i", left: 188.94, top: 175.63, rotate: -14.71),
    .init(id: "b2", char: "b", left: 202.26, top: 170.4, rotate: -13.41),
    .init(id: "a2", char: "a", left: 233.72, top: 163.47, rotate: -11.61),
    .init(id: "I", char: "I", left: 301.59, top: 150.78, rotate: -7.72),
    .init(id: "m", char: "m", left: 355.51, top: 145.06, rotate: -5.2),
    .init(id: "a3", char: "a", left: 404.57, top: 142.14, rotate: -3.08),
    .init(id: "m2", char: "m", left: 439.39, top: 140.76, rotate: -0.76),
]

let fontPath = "/Users/haimam/Projects/habiba-portfolio/assets/LiuJianMaoCao-Regular.woff2"
let fontSize: CGFloat = 77.085
let outputPath = "/Users/haimam/Projects/habiba-portfolio/js/curved-name-paths.json"

func svgPath(from cgPath: CGPath) -> String {
    var parts: [String] = []
    cgPath.applyWithBlock { element in
        let points = element.pointee.points
        switch element.pointee.type {
        case .moveToPoint:
            parts.append(String(format: "M %.4f %.4f", points[0].x, -points[0].y))
        case .addLineToPoint:
            parts.append(String(format: "L %.4f %.4f", points[0].x, -points[0].y))
        case .addQuadCurveToPoint:
            parts.append(
                String(
                    format: "Q %.4f %.4f %.4f %.4f",
                    points[0].x, -points[0].y, points[1].x, -points[1].y
                )
            )
        case .addCurveToPoint:
            parts.append(
                String(
                    format: "C %.4f %.4f %.4f %.4f %.4f %.4f",
                    points[0].x, -points[0].y, points[1].x, -points[1].y, points[2].x, -points[2].y
                )
            )
        case .closeSubpath:
            parts.append("Z")
        @unknown default:
            break
        }
    }
    return parts.joined(separator: " ")
}

func centeredPath(from cgPath: CGPath) -> (d: String, cx: Double, cy: Double) {
    let box = cgPath.boundingBox
    let cx = Double(box.midX)
    let cy = Double(-box.midY)
    var transform = CGAffineTransform(translationX: -box.midX, y: -box.midY)
    guard let translated = cgPath.copy(using: &transform) else {
        return (svgPath(from: cgPath), cx, cy)
    }
    return (svgPath(from: translated), cx, cy)
}

let fontURL = URL(fileURLWithPath: fontPath)
var registerError: Unmanaged<CFError>?
CTFontManagerRegisterFontsForURL(fontURL as CFURL, .process, &registerError)
if let error = registerError?.takeRetainedValue() {
    fputs("Font registration failed: \(error)\n", stderr)
    exit(1)
}

let font = CTFontCreateWithName("Liu Jian Mao Cao" as CFString, fontSize, nil)

struct GeneratedLetter: Codable {
    let id: String
    let char: String
    let left: Double
    let top: Double
    let rotate: Double
    let d: String
}

var generated: [GeneratedLetter] = []

for config in letterConfigs {
    var utf16 = Array(config.char.utf16)
    var glyph = CGGlyph()
    guard CTFontGetGlyphsForCharacters(font, &utf16, &glyph, 1),
          let path = CTFontCreatePathForGlyph(font, glyph, nil) else {
        fputs("Missing glyph for \(config.char)\n", stderr)
        exit(1)
    }

    let centered = centeredPath(from: path)
    generated.append(
        GeneratedLetter(
            id: config.id,
            char: config.char,
            left: config.left,
            top: config.top,
            rotate: config.rotate,
            d: centered.d
        )
    )
}

let encoder = JSONEncoder()
encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
let data = try encoder.encode(generated)
try data.write(to: URL(fileURLWithPath: outputPath))
print("Wrote \(generated.count) letters to \(outputPath)")

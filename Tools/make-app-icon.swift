// Renders the Loont app icon from the design system's AppIcon component:
// leaf-600 squircle (iOS masks the corners), white lowercase "l" in Bricolage
// Grotesque 800 with the apricot full stop. Run on macOS:
//   swift Tools/make-app-icon.swift Loont/Resources/Fonts/BricolageGrotesque.ttf Loont/Assets.xcassets/AppIcon.appiconset/AppIcon.png
import AppKit
import CoreText

let args = CommandLine.arguments
guard args.count == 3 else {
    FileHandle.standardError.write("usage: make-app-icon.swift <font.ttf> <out.png>\n".data(using: .utf8)!)
    exit(1)
}
let fontURL = URL(fileURLWithPath: args[1])
let outURL = URL(fileURLWithPath: args[2])
var error: Unmanaged<CFError>?
CTFontManagerRegisterFontsForURL(fontURL as CFURL, .process, &error)

let size: CGFloat = 1024
// Draw into a 1024 x 1024 pixel bitmap, whatever the display scale.
guard let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(size), pixelsHigh: Int(size), bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0) else { exit(2) }
rep.size = NSSize(width: size, height: size)
NSGraphicsContext.saveGraphicsState()
guard let graphics = NSGraphicsContext(bitmapImageRep: rep) else { exit(2) }
NSGraphicsContext.current = graphics
let ctx = graphics.cgContext
ctx.setFillColor(CGColor(red: 0x22 / 255, green: 0x74 / 255, blue: 0x4A / 255, alpha: 1))
ctx.fill(CGRect(x: 0, y: 0, width: size, height: size))
// Subtle darker base, as the component's inset shadow.
ctx.setFillColor(CGColor(red: 0, green: 0, blue: 0, alpha: 0.12))
ctx.fill(CGRect(x: 0, y: 0, width: size, height: size * 0.04))

let descriptor = CTFontDescriptorCreateWithAttributes([
    kCTFontNameAttribute: "BricolageGrotesque96ptExtraBold-Regular"
] as CFDictionary)
let font = CTFontCreateWithFontDescriptor(descriptor, size * 0.7, nil)
let attrs: [NSAttributedString.Key: Any] = [
    .font: font,
    .foregroundColor: NSColor.white,
    .kern: -0.04 * size * 0.7
]
let text = NSAttributedString(string: "l", attributes: attrs)
let line = CTLineCreateWithAttributedString(text)
let bounds = CTLineGetBoundsWithOptions(line, [.useGlyphPathBounds])
let dot = size * 0.15
let gap = size * 0.04
let totalWidth = bounds.width + gap + dot
let x = (size - totalWidth) / 2
let baseline = (size - bounds.height) / 2 - bounds.minY + size * 0.06
ctx.textPosition = CGPoint(x: x - bounds.minX, y: baseline)
CTLineDraw(line, ctx)
ctx.setFillColor(CGColor(red: 0xF0 / 255, green: 0x8A / 255, blue: 0x3A / 255, alpha: 1))
ctx.fillEllipse(in: CGRect(x: x + bounds.width + gap, y: baseline, width: dot, height: dot))
NSGraphicsContext.restoreGraphicsState()
guard let png = rep.representation(using: .png, properties: [:]) else { exit(4) }
try! png.write(to: outURL)
print("wrote \(outURL.path) \(png.count) bytes")

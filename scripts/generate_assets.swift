import AppKit
import CoreText

func makeRep(_ w: Int, _ h: Int, _ draw: (CGContext) -> Void) -> NSBitmapImageRep {
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: w, pixelsHigh: h,
        bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
        colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    let ctx = NSGraphicsContext(bitmapImageRep: rep)!
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = ctx
    draw(ctx.cgContext)
    NSGraphicsContext.restoreGraphicsState()
    return rep
}
func save(_ rep: NSBitmapImageRep, _ path: String) {
    try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: path))
}
func rgb(_ r: CGFloat, _ g: CGFloat, _ b: CGFloat, _ a: CGFloat = 1) -> CGColor {
    NSColor(calibratedRed: r/255, green: g/255, blue: b/255, alpha: a).cgColor
}
func text(_ cg: CGContext, _ s: String, _ x: CGFloat, _ y: CGFloat, _ size: CGFloat, _ bold: Bool, _ c: CGColor, _ h: Int) {
    let ps = bold ? "PingFangSC-Semibold" : "PingFangSC-Regular"
    let font = CTFontCreateWithName(ps as CFString, size, nil)
    var attrs: [NSAttributedString.Key: Any] = [:]
    attrs[NSAttributedString.Key(kCTFontAttributeName as String)] = font
    attrs[NSAttributedString.Key(kCTForegroundColorAttributeName as String)] = c
    let line = CTLineCreateWithAttributedString(NSAttributedString(string: s, attributes: attrs))
    cg.textPosition = CGPoint(x: x, y: CGFloat(h) - y)
    CTLineDraw(line, cg)
}
func bg(_ cg: CGContext, _ w: Int, _ h: Int) {
    let colors = [rgb(42, 23, 69), rgb(10, 10, 20)] as CFArray
    let g = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors, locations: [0, 1])!
    cg.drawLinearGradient(g, start: CGPoint(x: 0, y: CGFloat(h)), end: CGPoint(x: CGFloat(w), y: 0), options: [])
}
func accentLine(_ cg: CGContext, _ x0: CGFloat, _ x1: CGFloat, _ y: CGFloat, _ h: Int) {
    let colors = [rgb(189, 147, 249), rgb(255, 121, 198)] as CFArray
    let g = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors, locations: [0, 1])!
    cg.drawLinearGradient(g, start: CGPoint(x: x0, y: y), end: CGPoint(x: x1, y: y), options: [])
}
func play(_ cg: CGContext, _ cx: CGFloat, _ cy: CGFloat, _ r: CGFloat, _ c: CGColor) {
    cg.setFillColor(c)
    let p = CGMutablePath()
    p.move(to: CGPoint(x: cx - r * 0.22, y: cy - r))
    p.addLine(to: CGPoint(x: cx - r * 0.22, y: cy + r))
    p.addLine(to: CGPoint(x: cx + r * 0.78, y: cy))
    p.closeSubpath()
    cg.addPath(p); cg.fillPath()
    cg.setStrokeColor(c); cg.setLineWidth(4)
    cg.strokeEllipse(in: CGRect(x: cx - r, y: cy - r, width: r * 2, height: r * 2))
}

let base = CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : "."

// 1) 站点 og 图 1200x630
let og = makeRep(1200, 630) { cg in
    bg(cg, 1200, 630)
    accentLine(cg, 72, 340, 510, 630)
    play(cg, 120.0, 300.0, 52.0, rgb(189, 147, 249))
    text(cg, "OMOM VIDEO", 72, 205, 86, true, rgb(255, 255, 255), 630)
    text(cg, "视频集 · 记录精彩瞬间", 72, 320, 40, false, rgb(189, 147, 249), 630)
    text(cg, "Bilibili / YouTube", 72, 390, 28, false, rgb(139, 139, 167), 630)
}
save(og, "\(base)/static/images/og-image.png")

// 2) 示例视频封面 1280x720
let cover = makeRep(1280, 720) { cg in
    bg(cg, 1280, 720)
    play(cg, 640.0, 360.0, 90.0, rgb(189, 147, 249))
    text(cg, "示例视频", 640.0 - 170, 600.0, 64, true, rgb(255, 255, 255), 720)
}
save(cover, "\(base)/content/videos/sample-video/cover.png")

print("OK og-image + cover 已生成")

import SpriteKit

final class WorldScene: SKScene {
    var restorationProgress: Int = 0 {
        didSet {
            rebuildWorld(animated: true)
        }
    }

    private var didBuildInitialWorld = false

    convenience init(progress: Int) {
        self.init(size: CGSize(width: 360, height: 420))
        self.restorationProgress = progress
        scaleMode = .resizeFill
        backgroundColor = .clear
    }

    override func didMove(to view: SKView) {
        view.allowsTransparency = true
        view.backgroundColor = .clear
        if !didBuildInitialWorld {
            rebuildWorld(animated: false)
            didBuildInitialWorld = true
        }
    }

    override func didChangeSize(_ oldSize: CGSize) {
        rebuildWorld(animated: false)
    }

    func playSoftPulse() {
        let light = SKShapeNode(circleOfRadius: 30)
        light.fillColor = SKColor(red: 1.0, green: 0.82, blue: 0.48, alpha: 0.22)
        light.strokeColor = .clear
        light.position = CGPoint(x: size.width * 0.50, y: size.height * 0.53)
        light.zPosition = 12
        addChild(light)
        light.run(.sequence([
            .group([.scale(to: 4.2, duration: 1.2), .fadeOut(withDuration: 1.2)]),
            .removeFromParent()
        ]))
    }

    private func rebuildWorld(animated: Bool) {
        removeAllChildren()
        guard size.width > 0, size.height > 0 else { return }

        drawSky()
        drawGround()
        drawWater()
        drawHouse()
        drawTrees()
        drawFlowersAndLights()
        drawFog()
        addAmbientMotion()

        if animated {
            playSoftPulse()
        }
    }

    private var stage: Int {
        switch restorationProgress {
        case 0...25: return 0
        case 26...50: return 1
        case 51...75: return 2
        default: return 3
        }
    }

    private func drawSky() {
        let colors: [SKColor] = [
            SKColor(red: 0.53, green: 0.57, blue: 0.61, alpha: 1.0),
            SKColor(red: 0.68, green: 0.72, blue: 0.76, alpha: 1.0),
            SKColor(red: 0.72, green: 0.76, blue: 0.86, alpha: 1.0),
            SKColor(red: 0.95, green: 0.72, blue: 0.58, alpha: 1.0)
        ]
        backgroundColor = colors[stage]

        if stage >= 3 {
            for index in 0..<16 {
                let star = SKShapeNode(circleOfRadius: CGFloat.random(in: 1.0...2.2))
                star.fillColor = SKColor.white.withAlphaComponent(0.55)
                star.strokeColor = .clear
                star.position = CGPoint(
                    x: CGFloat(index * 29).truncatingRemainder(dividingBy: max(size.width, 1)),
                    y: CGFloat.random(in: size.height * 0.72...size.height * 0.93)
                )
                star.zPosition = 1
                addChild(star)
                star.run(.repeatForever(.sequence([
                    .fadeAlpha(to: 0.15, duration: Double.random(in: 1.6...2.5)),
                    .fadeAlpha(to: 0.65, duration: Double.random(in: 1.4...2.4))
                ])))
            }
        }
    }

    private func drawGround() {
        let ground = SKShapeNode(rect: CGRect(x: 0, y: 0, width: size.width, height: size.height * 0.38))
        ground.fillColor = [
            SKColor(red: 0.36, green: 0.39, blue: 0.37, alpha: 1.0),
            SKColor(red: 0.43, green: 0.50, blue: 0.43, alpha: 1.0),
            SKColor(red: 0.49, green: 0.61, blue: 0.46, alpha: 1.0),
            SKColor(red: 0.55, green: 0.68, blue: 0.48, alpha: 1.0)
        ][stage]
        ground.strokeColor = .clear
        ground.zPosition = 2
        addChild(ground)
    }

    private func drawWater() {
        let path = CGMutablePath()
        path.move(to: CGPoint(x: -20, y: size.height * 0.25))
        path.addCurve(
            to: CGPoint(x: size.width + 20, y: size.height * 0.20),
            control1: CGPoint(x: size.width * 0.28, y: size.height * 0.34),
            control2: CGPoint(x: size.width * 0.68, y: size.height * 0.11)
        )
        path.addLine(to: CGPoint(x: size.width + 20, y: 0))
        path.addLine(to: CGPoint(x: -20, y: 0))
        path.closeSubpath()

        let water = SKShapeNode(path: path)
        water.fillColor = [
            SKColor(red: 0.28, green: 0.32, blue: 0.35, alpha: 0.75),
            SKColor(red: 0.38, green: 0.54, blue: 0.60, alpha: 0.76),
            SKColor(red: 0.42, green: 0.66, blue: 0.72, alpha: 0.80),
            SKColor(red: 0.48, green: 0.74, blue: 0.78, alpha: 0.86)
        ][stage]
        water.strokeColor = .clear
        water.zPosition = 3
        addChild(water)

        for index in 0..<(stage + 2) {
            let ripple = SKShapeNode(ellipseIn: CGRect(x: 0, y: 0, width: 42 + index * 10, height: 8))
            ripple.strokeColor = SKColor.white.withAlphaComponent(0.16)
            ripple.lineWidth = 1
            ripple.fillColor = .clear
            ripple.position = CGPoint(
                x: size.width * CGFloat(0.20 + Double(index) * 0.19),
                y: size.height * CGFloat(0.12 + Double(index % 2) * 0.05)
            )
            ripple.zPosition = 4
            addChild(ripple)
            ripple.run(.repeatForever(.sequence([
                .moveBy(x: 14, y: 0, duration: 2.4),
                .moveBy(x: -14, y: 0, duration: 2.4)
            ])))
        }
    }

    private func drawHouse() {
        let baseRect = CGRect(x: size.width * 0.40, y: size.height * 0.34, width: size.width * 0.20, height: size.height * 0.14)
        let house = SKShapeNode(rect: baseRect, cornerRadius: 4)
        house.fillColor = [
            SKColor(red: 0.40, green: 0.39, blue: 0.38, alpha: 1.0),
            SKColor(red: 0.58, green: 0.48, blue: 0.41, alpha: 1.0),
            SKColor(red: 0.65, green: 0.50, blue: 0.42, alpha: 1.0),
            SKColor(red: 0.70, green: 0.53, blue: 0.43, alpha: 1.0)
        ][stage]
        house.strokeColor = .clear
        house.zPosition = 6
        addChild(house)

        let roofPath = CGMutablePath()
        roofPath.move(to: CGPoint(x: baseRect.minX - 8, y: baseRect.maxY))
        roofPath.addLine(to: CGPoint(x: baseRect.midX, y: baseRect.maxY + size.height * 0.07))
        roofPath.addLine(to: CGPoint(x: baseRect.maxX + 8, y: baseRect.maxY))
        roofPath.closeSubpath()
        let roof = SKShapeNode(path: roofPath)
        roof.fillColor = stage == 0 ? SKColor.darkGray : SKColor(red: 0.50, green: 0.25, blue: 0.20, alpha: 1.0)
        roof.strokeColor = .clear
        roof.zPosition = 7
        addChild(roof)

        let window = SKShapeNode(rect: CGRect(x: baseRect.midX - 9, y: baseRect.midY, width: 18, height: 16), cornerRadius: 3)
        window.fillColor = stage == 0
            ? SKColor(red: 0.26, green: 0.26, blue: 0.26, alpha: 1.0)
            : SKColor(red: 1.0, green: 0.78, blue: 0.35, alpha: 0.90)
        window.strokeColor = .clear
        window.zPosition = 8
        addChild(window)

        if stage >= 1 {
            let glow = SKShapeNode(circleOfRadius: 34)
            glow.fillColor = SKColor(red: 1.0, green: 0.72, blue: 0.35, alpha: CGFloat(0.10 + Double(stage) * 0.04))
            glow.strokeColor = .clear
            glow.position = CGPoint(x: baseRect.midX, y: baseRect.midY + 6)
            glow.zPosition = 5
            addChild(glow)
        }
    }

    private func drawTrees() {
        let treeCount = [0, 2, 4, 6][stage]
        guard treeCount > 0 else { return }
        for index in 0..<treeCount {
            let x = size.width * CGFloat(0.12 + Double(index) * 0.14)
            let y = size.height * CGFloat(index % 2 == 0 ? 0.36 : 0.31)
            addTree(at: CGPoint(x: x, y: y), scale: CGFloat.random(in: 0.78...1.08))
        }
    }

    private func addTree(at point: CGPoint, scale: CGFloat) {
        let trunk = SKShapeNode(rect: CGRect(x: point.x - 4 * scale, y: point.y - 28 * scale, width: 8 * scale, height: 32 * scale), cornerRadius: 2)
        trunk.fillColor = SKColor(red: 0.34, green: 0.22, blue: 0.15, alpha: 1.0)
        trunk.strokeColor = .clear
        trunk.zPosition = 5
        addChild(trunk)

        let crown = SKShapeNode(circleOfRadius: 22 * scale)
        crown.fillColor = SKColor(red: 0.22, green: 0.48 + CGFloat(stage) * 0.06, blue: 0.30, alpha: 1.0)
        crown.strokeColor = .clear
        crown.position = CGPoint(x: point.x, y: point.y + 6 * scale)
        crown.zPosition = 6
        addChild(crown)
    }

    private func drawFlowersAndLights() {
        if stage >= 2 {
            for _ in 0..<(stage * 9) {
                let flower = SKShapeNode(circleOfRadius: CGFloat.random(in: 2...3.8))
                flower.fillColor = [SKColor.systemPink, SKColor.systemYellow, SKColor.white].randomElement() ?? .white
                flower.strokeColor = .clear
                flower.position = CGPoint(
                    x: CGFloat.random(in: size.width * 0.06...size.width * 0.94),
                    y: CGFloat.random(in: size.height * 0.28...size.height * 0.36)
                )
                flower.zPosition = 9
                addChild(flower)
            }
        }

        if stage >= 2 {
            for _ in 0..<(stage * 4) {
                let light = SKShapeNode(circleOfRadius: 3)
                light.fillColor = SKColor(red: 1.0, green: 0.86, blue: 0.46, alpha: 0.8)
                light.strokeColor = .clear
                light.position = CGPoint(
                    x: CGFloat.random(in: size.width * 0.12...size.width * 0.88),
                    y: CGFloat.random(in: size.height * 0.43...size.height * 0.70)
                )
                light.zPosition = 11
                addChild(light)
                light.run(.repeatForever(.sequence([
                    .moveBy(x: CGFloat.random(in: -10...10), y: CGFloat.random(in: 8...18), duration: Double.random(in: 1.8...2.8)),
                    .moveBy(x: CGFloat.random(in: -8...8), y: CGFloat.random(in: -18...(-8)), duration: Double.random(in: 1.8...2.8))
                ])))
            }
        }
    }

    private func drawFog() {
        let fogAlpha = [0.50, 0.30, 0.16, 0.05][stage]
        guard fogAlpha > 0 else { return }
        for index in 0..<5 {
            let fog = SKShapeNode(ellipseIn: CGRect(x: 0, y: 0, width: size.width * 0.58, height: 44))
            fog.fillColor = SKColor.white.withAlphaComponent(CGFloat(fogAlpha))
            fog.strokeColor = .clear
            fog.position = CGPoint(
                x: CGFloat(index) * size.width * 0.24 - size.width * 0.12,
                y: size.height * CGFloat(0.48 + Double(index % 3) * 0.08)
            )
            fog.zPosition = 20
            addChild(fog)
            fog.run(.repeatForever(.sequence([
                .moveBy(x: 22, y: 0, duration: 5.5),
                .moveBy(x: -22, y: 0, duration: 5.5)
            ])))
        }
    }

    private func addAmbientMotion() {
        let overlay = SKShapeNode(rect: CGRect(origin: .zero, size: size))
        overlay.fillColor = SKColor.black.withAlphaComponent(stage == 0 ? 0.12 : 0.0)
        overlay.strokeColor = .clear
        overlay.zPosition = 30
        addChild(overlay)
    }
}

import SwiftUI

// MARK: - Artistic Constellation Figures (Canvas-drawn, no assets)

struct ConstellationFigure: View {
    let name: String
    let size: CGFloat
    var color: Color = .zenithCyan
    var opacity: Double = 1.0
    
    var body: some View {
        Canvas { ctx, canvasSize in
            let s = min(canvasSize.width, canvasSize.height)
            let scale = s / 100.0
            
            ctx.opacity = opacity
            
            switch name {
            case "Orion":       drawOrion(ctx: &ctx, scale: scale)
            case "Cassiopeia":  drawCassiopeia(ctx: &ctx, scale: scale)
            case "Gemini":      drawGemini(ctx: &ctx, scale: scale)
            case "Taurus":      drawTaurus(ctx: &ctx, scale: scale)
            case "Auriga":      drawAuriga(ctx: &ctx, scale: scale)
            case "Leo":         drawLeo(ctx: &ctx, scale: scale)
            case "Ursa Major":  drawUrsaMajor(ctx: &ctx, scale: scale)
            case "Cancer":      drawCancer(ctx: &ctx, scale: scale)
            case "Boötes":      drawBootes(ctx: &ctx, scale: scale)
            case "Virgo":       drawVirgo(ctx: &ctx, scale: scale)
            case "Cygnus":      drawCygnus(ctx: &ctx, scale: scale)
            case "Aquila":      drawAquila(ctx: &ctx, scale: scale)
            case "Lyra":        drawLyra(ctx: &ctx, scale: scale)
            case "Hercules":    drawHercules(ctx: &ctx, scale: scale)
            case "Corona Borealis": drawCorona(ctx: &ctx, scale: scale)
            case "Pegasus":     drawPegasus(ctx: &ctx, scale: scale)
            case "Perseus":     drawPerseus(ctx: &ctx, scale: scale)
            case "Andromeda":   drawAndromeda(ctx: &ctx, scale: scale)
            case "Aries":       drawAries(ctx: &ctx, scale: scale)
            default:            drawDefault(ctx: &ctx, scale: scale)
            }
        }
        .frame(width: size, height: size)
    }
    
    // MARK: - WINTER
    
    private func drawOrion(ctx: inout GraphicsContext, scale: CGFloat) {
        // Hunter with raised arms and belt
        var path = Path()
        let s = scale
        // Head
        path.addEllipse(in: CGRect(x: 45*s, y: 10*s, width: 10*s, height: 10*s))
        // Torso
        path.move(to: CGPoint(x: 50*s, y: 20*s))
        path.addLine(to: CGPoint(x: 50*s, y: 55*s))
        // Left arm (raised with bow)
        path.move(to: CGPoint(x: 50*s, y: 30*s))
        path.addLine(to: CGPoint(x: 25*s, y: 18*s))
        // Right arm (raised)
        path.move(to: CGPoint(x: 50*s, y: 30*s))
        path.addLine(to: CGPoint(x: 75*s, y: 22*s))
        // Left leg
        path.move(to: CGPoint(x: 50*s, y: 55*s))
        path.addLine(to: CGPoint(x: 35*s, y: 85*s))
        // Right leg
        path.move(to: CGPoint(x: 50*s, y: 55*s))
        path.addLine(to: CGPoint(x: 65*s, y: 85*s))
        // Belt (3 dots)
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
        for i in 0..<3 {
            let bx = (43.0 + Double(i) * 7.0) * Double(s)
            ctx.fill(Path(ellipseIn: CGRect(x: bx, y: 43*Double(s), width: 3*Double(s), height: 3*Double(s))),
                     with: .color(.white))
        }
    }
    
    private func drawCassiopeia(ctx: inout GraphicsContext, scale: CGFloat) {
        // Queen on throne — W shape with crown
        var path = Path()
        let s = scale
        // Crown
        path.move(to: CGPoint(x: 38*s, y: 15*s))
        path.addLine(to: CGPoint(x: 42*s, y: 8*s))
        path.addLine(to: CGPoint(x: 46*s, y: 15*s))
        path.addLine(to: CGPoint(x: 50*s, y: 8*s))
        path.addLine(to: CGPoint(x: 54*s, y: 15*s))
        path.addLine(to: CGPoint(x: 58*s, y: 8*s))
        path.addLine(to: CGPoint(x: 62*s, y: 15*s))
        // Head
        path.addEllipse(in: CGRect(x: 44*s, y: 16*s, width: 12*s, height: 12*s))
        // Body
        path.move(to: CGPoint(x: 50*s, y: 28*s))
        path.addLine(to: CGPoint(x: 50*s, y: 55*s))
        // Arms on throne rests
        path.move(to: CGPoint(x: 50*s, y: 35*s))
        path.addLine(to: CGPoint(x: 30*s, y: 45*s))
        path.move(to: CGPoint(x: 50*s, y: 35*s))
        path.addLine(to: CGPoint(x: 70*s, y: 45*s))
        // Throne
        path.move(to: CGPoint(x: 25*s, y: 30*s))
        path.addLine(to: CGPoint(x: 25*s, y: 65*s))
        path.addLine(to: CGPoint(x: 75*s, y: 65*s))
        path.addLine(to: CGPoint(x: 75*s, y: 30*s))
        // Legs
        path.move(to: CGPoint(x: 50*s, y: 55*s))
        path.addLine(to: CGPoint(x: 42*s, y: 80*s))
        path.move(to: CGPoint(x: 50*s, y: 55*s))
        path.addLine(to: CGPoint(x: 58*s, y: 80*s))
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
    }
    
    private func drawGemini(ctx: inout GraphicsContext, scale: CGFloat) {
        // Twin figures side by side
        let s = scale
        for xOffset in [28.0, 58.0] {
            var path = Path()
            // Head
            path.addEllipse(in: CGRect(x: (xOffset+2)*s, y: 15*s, width: 9*s, height: 9*s))
            // Body
            path.move(to: CGPoint(x: (xOffset+6.5)*s, y: 24*s))
            path.addLine(to: CGPoint(x: (xOffset+6.5)*s, y: 55*s))
            // Arms
            path.move(to: CGPoint(x: (xOffset+6.5)*s, y: 32*s))
            path.addLine(to: CGPoint(x: (xOffset-5)*s, y: 42*s))
            path.move(to: CGPoint(x: (xOffset+6.5)*s, y: 32*s))
            path.addLine(to: CGPoint(x: (xOffset+18)*s, y: 42*s))
            // Legs
            path.move(to: CGPoint(x: (xOffset+6.5)*s, y: 55*s))
            path.addLine(to: CGPoint(x: (xOffset)*s, y: 80*s))
            path.move(to: CGPoint(x: (xOffset+6.5)*s, y: 55*s))
            path.addLine(to: CGPoint(x: (xOffset+13)*s, y: 80*s))
            ctx.stroke(path, with: .color(color), lineWidth: 1.5)
        }
        // Holding hands line
        var hand = Path()
        hand.move(to: CGPoint(x: 46*s, y: 42*s))
        hand.addLine(to: CGPoint(x: 53*s, y: 42*s))
        ctx.stroke(hand, with: .color(color.opacity(0.6)), lineWidth: 1)
    }
    
    private func drawTaurus(ctx: inout GraphicsContext, scale: CGFloat) {
        // Bull head with horns
        var path = Path()
        let s = scale
        // Head
        path.addEllipse(in: CGRect(x: 30*s, y: 35*s, width: 40*s, height: 30*s))
        // Left horn
        path.move(to: CGPoint(x: 33*s, y: 38*s))
        path.addQuadCurve(to: CGPoint(x: 15*s, y: 10*s), control: CGPoint(x: 18*s, y: 30*s))
        // Right horn
        path.move(to: CGPoint(x: 67*s, y: 38*s))
        path.addQuadCurve(to: CGPoint(x: 85*s, y: 10*s), control: CGPoint(x: 82*s, y: 30*s))
        // Eye
        ctx.fill(Path(ellipseIn: CGRect(x: 42*s, y: 44*s, width: 5*s, height: 5*s)), with: .color(.white))
        ctx.fill(Path(ellipseIn: CGRect(x: 55*s, y: 44*s, width: 5*s, height: 5*s)), with: .color(.white))
        // Nose
        path.move(to: CGPoint(x: 45*s, y: 58*s))
        path.addLine(to: CGPoint(x: 55*s, y: 58*s))
        // Body hint
        path.move(to: CGPoint(x: 50*s, y: 65*s))
        path.addLine(to: CGPoint(x: 50*s, y: 90*s))
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
    }
    
    private func drawAuriga(ctx: inout GraphicsContext, scale: CGFloat) {
        // Charioteer
        var path = Path()
        let s = scale
        // Head
        path.addEllipse(in: CGRect(x: 43*s, y: 8*s, width: 14*s, height: 14*s))
        // Body
        path.move(to: CGPoint(x: 50*s, y: 22*s))
        path.addLine(to: CGPoint(x: 50*s, y: 55*s))
        // Reins (arms forward)
        path.move(to: CGPoint(x: 50*s, y: 32*s))
        path.addLine(to: CGPoint(x: 25*s, y: 40*s))
        path.addLine(to: CGPoint(x: 15*s, y: 55*s))
        path.move(to: CGPoint(x: 50*s, y: 32*s))
        path.addLine(to: CGPoint(x: 75*s, y: 40*s))
        path.addLine(to: CGPoint(x: 85*s, y: 55*s))
        // Chariot wheel
        path.addEllipse(in: CGRect(x: 30*s, y: 65*s, width: 20*s, height: 20*s))
        path.addEllipse(in: CGRect(x: 55*s, y: 65*s, width: 20*s, height: 20*s))
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
    }
    
    // MARK: - SPRING
    
    private func drawLeo(ctx: inout GraphicsContext, scale: CGFloat) {
        // Majestic lion
        var path = Path()
        let s = scale
        // Mane (larger circle)
        path.addEllipse(in: CGRect(x: 20*s, y: 18*s, width: 35*s, height: 35*s))
        // Head
        path.addEllipse(in: CGRect(x: 28*s, y: 25*s, width: 20*s, height: 20*s))
        // Body
        path.move(to: CGPoint(x: 48*s, y: 40*s))
        path.addQuadCurve(to: CGPoint(x: 82*s, y: 45*s), control: CGPoint(x: 65*s, y: 30*s))
        // Tail
        path.addQuadCurve(to: CGPoint(x: 90*s, y: 25*s), control: CGPoint(x: 92*s, y: 35*s))
        // Front legs
        path.move(to: CGPoint(x: 38*s, y: 50*s))
        path.addLine(to: CGPoint(x: 32*s, y: 82*s))
        path.move(to: CGPoint(x: 45*s, y: 50*s))
        path.addLine(to: CGPoint(x: 42*s, y: 82*s))
        // Back legs
        path.move(to: CGPoint(x: 72*s, y: 50*s))
        path.addLine(to: CGPoint(x: 68*s, y: 82*s))
        path.move(to: CGPoint(x: 80*s, y: 48*s))
        path.addLine(to: CGPoint(x: 78*s, y: 82*s))
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
        // Eye
        ctx.fill(Path(ellipseIn: CGRect(x: 36*s, y: 32*s, width: 4*s, height: 4*s)), with: .color(.white))
    }
    
    private func drawUrsaMajor(ctx: inout GraphicsContext, scale: CGFloat) {
        // Great Bear
        var path = Path()
        let s = scale
        // Body (large oval)
        path.addEllipse(in: CGRect(x: 25*s, y: 30*s, width: 45*s, height: 30*s))
        // Head
        path.addEllipse(in: CGRect(x: 12*s, y: 22*s, width: 20*s, height: 18*s))
        // Ears
        path.addEllipse(in: CGRect(x: 15*s, y: 16*s, width: 7*s, height: 7*s))
        path.addEllipse(in: CGRect(x: 25*s, y: 16*s, width: 7*s, height: 7*s))
        // Legs
        path.move(to: CGPoint(x: 32*s, y: 58*s))
        path.addLine(to: CGPoint(x: 28*s, y: 82*s))
        path.move(to: CGPoint(x: 42*s, y: 60*s))
        path.addLine(to: CGPoint(x: 40*s, y: 82*s))
        path.move(to: CGPoint(x: 58*s, y: 58*s))
        path.addLine(to: CGPoint(x: 56*s, y: 82*s))
        path.move(to: CGPoint(x: 65*s, y: 55*s))
        path.addLine(to: CGPoint(x: 66*s, y: 82*s))
        // Tail
        path.move(to: CGPoint(x: 70*s, y: 40*s))
        path.addQuadCurve(to: CGPoint(x: 88*s, y: 30*s), control: CGPoint(x: 82*s, y: 42*s))
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
    }
    
    private func drawCancer(ctx: inout GraphicsContext, scale: CGFloat) {
        // Crab
        var path = Path()
        let s = scale
        // Body (oval)
        path.addEllipse(in: CGRect(x: 30*s, y: 35*s, width: 40*s, height: 25*s))
        // Left claw
        path.move(to: CGPoint(x: 30*s, y: 42*s))
        path.addLine(to: CGPoint(x: 15*s, y: 30*s))
        path.addLine(to: CGPoint(x: 10*s, y: 25*s))
        path.move(to: CGPoint(x: 15*s, y: 30*s))
        path.addLine(to: CGPoint(x: 8*s, y: 32*s))
        // Right claw
        path.move(to: CGPoint(x: 70*s, y: 42*s))
        path.addLine(to: CGPoint(x: 85*s, y: 30*s))
        path.addLine(to: CGPoint(x: 90*s, y: 25*s))
        path.move(to: CGPoint(x: 85*s, y: 30*s))
        path.addLine(to: CGPoint(x: 92*s, y: 32*s))
        // Legs (3 per side)
        for i in 0..<3 {
            let y = (48.0 + Double(i) * 5.0) * Double(s)
            path.move(to: CGPoint(x: 32*s, y: y))
            path.addLine(to: CGPoint(x: (18 - Double(i) * 3)*s, y: y + 10*Double(s)))
            path.move(to: CGPoint(x: 68*s, y: y))
            path.addLine(to: CGPoint(x: (82 + Double(i) * 3)*s, y: y + 10*Double(s)))
        }
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
    }
    
    private func drawBootes(ctx: inout GraphicsContext, scale: CGFloat) {
        // Herdsman with staff
        var path = Path()
        let s = scale
        // Head
        path.addEllipse(in: CGRect(x: 42*s, y: 8*s, width: 12*s, height: 12*s))
        // Body
        path.move(to: CGPoint(x: 48*s, y: 20*s))
        path.addLine(to: CGPoint(x: 48*s, y: 55*s))
        // Left arm (holding staff)
        path.move(to: CGPoint(x: 48*s, y: 30*s))
        path.addLine(to: CGPoint(x: 28*s, y: 40*s))
        // Staff
        path.move(to: CGPoint(x: 28*s, y: 10*s))
        path.addLine(to: CGPoint(x: 28*s, y: 75*s))
        // Right arm
        path.move(to: CGPoint(x: 48*s, y: 30*s))
        path.addLine(to: CGPoint(x: 68*s, y: 45*s))
        // Legs
        path.move(to: CGPoint(x: 48*s, y: 55*s))
        path.addLine(to: CGPoint(x: 38*s, y: 85*s))
        path.move(to: CGPoint(x: 48*s, y: 55*s))
        path.addLine(to: CGPoint(x: 58*s, y: 85*s))
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
    }
    
    private func drawVirgo(ctx: inout GraphicsContext, scale: CGFloat) {
        // Maiden with wheat sheaf
        var path = Path()
        let s = scale
        // Head
        path.addEllipse(in: CGRect(x: 43*s, y: 5*s, width: 14*s, height: 14*s))
        // Hair
        path.move(to: CGPoint(x: 43*s, y: 12*s))
        path.addQuadCurve(to: CGPoint(x: 35*s, y: 30*s), control: CGPoint(x: 36*s, y: 18*s))
        path.move(to: CGPoint(x: 57*s, y: 12*s))
        path.addQuadCurve(to: CGPoint(x: 65*s, y: 30*s), control: CGPoint(x: 64*s, y: 18*s))
        // Body (dress)
        path.move(to: CGPoint(x: 50*s, y: 19*s))
        path.addLine(to: CGPoint(x: 50*s, y: 45*s))
        path.addLine(to: CGPoint(x: 35*s, y: 85*s))
        path.move(to: CGPoint(x: 50*s, y: 45*s))
        path.addLine(to: CGPoint(x: 65*s, y: 85*s))
        // Dress hem
        path.move(to: CGPoint(x: 35*s, y: 85*s))
        path.addLine(to: CGPoint(x: 65*s, y: 85*s))
        // Arms
        path.move(to: CGPoint(x: 50*s, y: 30*s))
        path.addLine(to: CGPoint(x: 72*s, y: 38*s))
        // Wheat sheaf
        path.move(to: CGPoint(x: 72*s, y: 38*s))
        path.addLine(to: CGPoint(x: 78*s, y: 20*s))
        path.move(to: CGPoint(x: 72*s, y: 38*s))
        path.addLine(to: CGPoint(x: 82*s, y: 22*s))
        path.move(to: CGPoint(x: 72*s, y: 38*s))
        path.addLine(to: CGPoint(x: 85*s, y: 26*s))
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
    }
    
    // MARK: - SUMMER
    
    private func drawCygnus(ctx: inout GraphicsContext, scale: CGFloat) {
        // Swan in flight (cross shape)
        var path = Path()
        let s = scale
        // Body (vertical)
        path.move(to: CGPoint(x: 50*s, y: 15*s))
        path.addLine(to: CGPoint(x: 50*s, y: 80*s))
        // Wings (horizontal)
        path.move(to: CGPoint(x: 15*s, y: 35*s))
        path.addQuadCurve(to: CGPoint(x: 50*s, y: 42*s), control: CGPoint(x: 30*s, y: 30*s))
        path.addQuadCurve(to: CGPoint(x: 85*s, y: 35*s), control: CGPoint(x: 70*s, y: 30*s))
        // Head
        path.addEllipse(in: CGRect(x: 46*s, y: 10*s, width: 8*s, height: 8*s))
        // Tail feathers
        path.move(to: CGPoint(x: 50*s, y: 80*s))
        path.addLine(to: CGPoint(x: 42*s, y: 88*s))
        path.move(to: CGPoint(x: 50*s, y: 80*s))
        path.addLine(to: CGPoint(x: 50*s, y: 90*s))
        path.move(to: CGPoint(x: 50*s, y: 80*s))
        path.addLine(to: CGPoint(x: 58*s, y: 88*s))
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
    }
    
    private func drawAquila(ctx: inout GraphicsContext, scale: CGFloat) {
        // Eagle with spread wings
        var path = Path()
        let s = scale
        // Head
        path.addEllipse(in: CGRect(x: 45*s, y: 20*s, width: 10*s, height: 10*s))
        // Beak
        path.move(to: CGPoint(x: 50*s, y: 28*s))
        path.addLine(to: CGPoint(x: 50*s, y: 34*s))
        // Body
        path.move(to: CGPoint(x: 50*s, y: 30*s))
        path.addLine(to: CGPoint(x: 50*s, y: 65*s))
        // Left wing
        path.move(to: CGPoint(x: 50*s, y: 38*s))
        path.addQuadCurve(to: CGPoint(x: 8*s, y: 25*s), control: CGPoint(x: 25*s, y: 28*s))
        // Right wing
        path.move(to: CGPoint(x: 50*s, y: 38*s))
        path.addQuadCurve(to: CGPoint(x: 92*s, y: 25*s), control: CGPoint(x: 75*s, y: 28*s))
        // Tail
        path.move(to: CGPoint(x: 50*s, y: 65*s))
        path.addLine(to: CGPoint(x: 40*s, y: 82*s))
        path.move(to: CGPoint(x: 50*s, y: 65*s))
        path.addLine(to: CGPoint(x: 50*s, y: 85*s))
        path.move(to: CGPoint(x: 50*s, y: 65*s))
        path.addLine(to: CGPoint(x: 60*s, y: 82*s))
        // Talons
        path.move(to: CGPoint(x: 45*s, y: 65*s))
        path.addLine(to: CGPoint(x: 38*s, y: 72*s))
        path.move(to: CGPoint(x: 55*s, y: 65*s))
        path.addLine(to: CGPoint(x: 62*s, y: 72*s))
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
    }
    
    private func drawLyra(ctx: inout GraphicsContext, scale: CGFloat) {
        // Harp/Lyre
        var path = Path()
        let s = scale
        // Frame top
        path.move(to: CGPoint(x: 25*s, y: 15*s))
        path.addQuadCurve(to: CGPoint(x: 75*s, y: 15*s), control: CGPoint(x: 50*s, y: 5*s))
        // Frame left
        path.move(to: CGPoint(x: 25*s, y: 15*s))
        path.addLine(to: CGPoint(x: 30*s, y: 75*s))
        // Frame right
        path.move(to: CGPoint(x: 75*s, y: 15*s))
        path.addLine(to: CGPoint(x: 70*s, y: 75*s))
        // Base
        path.move(to: CGPoint(x: 30*s, y: 75*s))
        path.addQuadCurve(to: CGPoint(x: 70*s, y: 75*s), control: CGPoint(x: 50*s, y: 85*s))
        // Strings
        for i in 0..<5 {
            let x = (35.0 + Double(i) * 7.5) * Double(s)
            path.move(to: CGPoint(x: x, y: 20*Double(s)))
            path.addLine(to: CGPoint(x: x, y: 72*Double(s)))
        }
        // Vega star at top
        ctx.fill(Path(ellipseIn: CGRect(x: 47*s, y: 3*s, width: 6*s, height: 6*s)), with: .color(.white))
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
    }
    
    private func drawHercules(ctx: inout GraphicsContext, scale: CGFloat) {
        // Muscular hero with club
        var path = Path()
        let s = scale
        // Head
        path.addEllipse(in: CGRect(x: 42*s, y: 5*s, width: 14*s, height: 14*s))
        // Shoulders (broader)
        path.move(to: CGPoint(x: 30*s, y: 25*s))
        path.addLine(to: CGPoint(x: 70*s, y: 25*s))
        // Body
        path.move(to: CGPoint(x: 49*s, y: 19*s))
        path.addLine(to: CGPoint(x: 49*s, y: 55*s))
        // Left arm (holding club up)
        path.move(to: CGPoint(x: 30*s, y: 25*s))
        path.addLine(to: CGPoint(x: 18*s, y: 12*s))
        // Club
        path.move(to: CGPoint(x: 18*s, y: 12*s))
        path.addLine(to: CGPoint(x: 10*s, y: 2*s))
        path.addEllipse(in: CGRect(x: 5*s, y: 0, width: 10*s, height: 6*s))
        // Right arm
        path.move(to: CGPoint(x: 70*s, y: 25*s))
        path.addLine(to: CGPoint(x: 80*s, y: 40*s))
        // Legs (wide stance)
        path.move(to: CGPoint(x: 49*s, y: 55*s))
        path.addLine(to: CGPoint(x: 30*s, y: 88*s))
        path.move(to: CGPoint(x: 49*s, y: 55*s))
        path.addLine(to: CGPoint(x: 68*s, y: 88*s))
        ctx.stroke(path, with: .color(color), lineWidth: 1.8)
    }
    
    private func drawCorona(ctx: inout GraphicsContext, scale: CGFloat) {
        // Crown / semicircle of stars
        let s = scale
        let center = CGPoint(x: 50*s, y: 50*s)
        let radius = 30.0 * Double(s)
        
        // Arc
        var path = Path()
        path.addArc(center: center, radius: radius, startAngle: .degrees(200), endAngle: .degrees(340), clockwise: false)
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
        
        // Stars along the arc
        for i in 0..<7 {
            let angle = (200.0 + Double(i) * 20.0) * .pi / 180.0
            let sx = 50.0 * Double(s) + cos(angle) * radius
            let sy = 50.0 * Double(s) + sin(angle) * radius
            let starSize = i == 3 ? 5.0 : 3.5
            ctx.fill(Path(ellipseIn: CGRect(x: sx - starSize/2, y: sy - starSize/2, width: starSize, height: starSize)),
                     with: .color(.white))
        }
    }
    
    // MARK: - AUTUMN
    
    private func drawPegasus(ctx: inout GraphicsContext, scale: CGFloat) {
        // Winged horse
        var path = Path()
        let s = scale
        // Head
        path.addEllipse(in: CGRect(x: 15*s, y: 25*s, width: 14*s, height: 12*s))
        // Neck
        path.move(to: CGPoint(x: 29*s, y: 32*s))
        path.addLine(to: CGPoint(x: 40*s, y: 40*s))
        // Body
        path.addEllipse(in: CGRect(x: 35*s, y: 35*s, width: 35*s, height: 22*s))
        // Wings
        path.move(to: CGPoint(x: 45*s, y: 36*s))
        path.addQuadCurve(to: CGPoint(x: 35*s, y: 8*s), control: CGPoint(x: 30*s, y: 15*s))
        path.move(to: CGPoint(x: 55*s, y: 36*s))
        path.addQuadCurve(to: CGPoint(x: 65*s, y: 8*s), control: CGPoint(x: 70*s, y: 15*s))
        // Legs
        path.move(to: CGPoint(x: 42*s, y: 55*s))
        path.addLine(to: CGPoint(x: 38*s, y: 82*s))
        path.move(to: CGPoint(x: 50*s, y: 57*s))
        path.addLine(to: CGPoint(x: 48*s, y: 82*s))
        path.move(to: CGPoint(x: 60*s, y: 55*s))
        path.addLine(to: CGPoint(x: 62*s, y: 82*s))
        path.move(to: CGPoint(x: 67*s, y: 53*s))
        path.addLine(to: CGPoint(x: 70*s, y: 82*s))
        // Tail
        path.move(to: CGPoint(x: 70*s, y: 45*s))
        path.addQuadCurve(to: CGPoint(x: 88*s, y: 35*s), control: CGPoint(x: 85*s, y: 48*s))
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
    }
    
    private func drawPerseus(ctx: inout GraphicsContext, scale: CGFloat) {
        // Hero with sword
        var path = Path()
        let s = scale
        // Head
        path.addEllipse(in: CGRect(x: 43*s, y: 5*s, width: 14*s, height: 14*s))
        // Body
        path.move(to: CGPoint(x: 50*s, y: 19*s))
        path.addLine(to: CGPoint(x: 50*s, y: 55*s))
        // Left arm (holding Medusa head)
        path.move(to: CGPoint(x: 50*s, y: 28*s))
        path.addLine(to: CGPoint(x: 25*s, y: 40*s))
        path.addEllipse(in: CGRect(x: 16*s, y: 36*s, width: 12*s, height: 12*s))
        // Right arm (sword raised)
        path.move(to: CGPoint(x: 50*s, y: 28*s))
        path.addLine(to: CGPoint(x: 75*s, y: 15*s))
        path.addLine(to: CGPoint(x: 82*s, y: 5*s))
        // Legs
        path.move(to: CGPoint(x: 50*s, y: 55*s))
        path.addLine(to: CGPoint(x: 38*s, y: 85*s))
        path.move(to: CGPoint(x: 50*s, y: 55*s))
        path.addLine(to: CGPoint(x: 62*s, y: 85*s))
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
    }
    
    private func drawAndromeda(ctx: inout GraphicsContext, scale: CGFloat) {
        // Chained princess
        var path = Path()
        let s = scale
        // Head
        path.addEllipse(in: CGRect(x: 43*s, y: 5*s, width: 14*s, height: 14*s))
        // Hair flowing
        path.move(to: CGPoint(x: 43*s, y: 12*s))
        path.addQuadCurve(to: CGPoint(x: 30*s, y: 25*s), control: CGPoint(x: 33*s, y: 15*s))
        path.move(to: CGPoint(x: 57*s, y: 12*s))
        path.addQuadCurve(to: CGPoint(x: 70*s, y: 25*s), control: CGPoint(x: 67*s, y: 15*s))
        // Body (dress)
        path.move(to: CGPoint(x: 50*s, y: 19*s))
        path.addLine(to: CGPoint(x: 50*s, y: 50*s))
        path.addLine(to: CGPoint(x: 35*s, y: 85*s))
        path.move(to: CGPoint(x: 50*s, y: 50*s))
        path.addLine(to: CGPoint(x: 65*s, y: 85*s))
        // Arms chained outward
        path.move(to: CGPoint(x: 50*s, y: 30*s))
        path.addLine(to: CGPoint(x: 15*s, y: 25*s))
        path.move(to: CGPoint(x: 50*s, y: 30*s))
        path.addLine(to: CGPoint(x: 85*s, y: 25*s))
        // Chain links (small circles at wrists)
        path.addEllipse(in: CGRect(x: 10*s, y: 22*s, width: 6*s, height: 6*s))
        path.addEllipse(in: CGRect(x: 84*s, y: 22*s, width: 6*s, height: 6*s))
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
    }
    
    private func drawAries(ctx: inout GraphicsContext, scale: CGFloat) {
        // Ram with curved horns
        var path = Path()
        let s = scale
        // Head
        path.addEllipse(in: CGRect(x: 35*s, y: 25*s, width: 20*s, height: 18*s))
        // Left horn (spiral)
        path.move(to: CGPoint(x: 37*s, y: 28*s))
        path.addQuadCurve(to: CGPoint(x: 18*s, y: 15*s), control: CGPoint(x: 22*s, y: 22*s))
        path.addQuadCurve(to: CGPoint(x: 25*s, y: 35*s), control: CGPoint(x: 12*s, y: 25*s))
        // Right horn (spiral)
        path.move(to: CGPoint(x: 53*s, y: 28*s))
        path.addQuadCurve(to: CGPoint(x: 72*s, y: 15*s), control: CGPoint(x: 68*s, y: 22*s))
        path.addQuadCurve(to: CGPoint(x: 65*s, y: 35*s), control: CGPoint(x: 78*s, y: 25*s))
        // Body
        path.move(to: CGPoint(x: 45*s, y: 43*s))
        path.addQuadCurve(to: CGPoint(x: 70*s, y: 48*s), control: CGPoint(x: 55*s, y: 40*s))
        // Legs
        path.move(to: CGPoint(x: 40*s, y: 50*s))
        path.addLine(to: CGPoint(x: 38*s, y: 80*s))
        path.move(to: CGPoint(x: 50*s, y: 52*s))
        path.addLine(to: CGPoint(x: 48*s, y: 80*s))
        path.move(to: CGPoint(x: 60*s, y: 50*s))
        path.addLine(to: CGPoint(x: 62*s, y: 80*s))
        path.move(to: CGPoint(x: 68*s, y: 48*s))
        path.addLine(to: CGPoint(x: 70*s, y: 80*s))
        ctx.stroke(path, with: .color(color), lineWidth: 1.5)
        // Eye
        ctx.fill(Path(ellipseIn: CGRect(x: 42*s, y: 31*s, width: 4*s, height: 4*s)), with: .color(.white))
    }
    
    // MARK: - Default
    
    private func drawDefault(ctx: inout GraphicsContext, scale: CGFloat) {
        let s = scale
        // Simple star burst
        let center = CGPoint(x: 50*s, y: 50*s)
        let rays = 8
        for i in 0..<rays {
            let angle = Double(i) / Double(rays) * .pi * 2
            var path = Path()
            path.move(to: center)
            let r = 35.0 * Double(s)
            path.addLine(to: CGPoint(x: 50*Double(s) + cos(angle) * r, y: 50*Double(s) + sin(angle) * r))
            ctx.stroke(path, with: .color(color), lineWidth: 1.5)
        }
        ctx.fill(Path(ellipseIn: CGRect(x: 45*s, y: 45*s, width: 10*s, height: 10*s)), with: .color(.white))
    }
}

// MARK: - Mini Constellation Preview (for menu cards)

struct MiniConstellationPreview: View {
    let constellation: Constellation
    
    var body: some View {
        Canvas { ctx, size in
            let s = min(size.width, size.height)
            
            // Find bounds of star positions
            let xs = constellation.stars.map { $0.normalizedPosition.x }
            let ys = constellation.stars.map { $0.normalizedPosition.y }
            guard let minX = xs.min(), let maxX = xs.max(),
                  let minY = ys.min(), let maxY = ys.max() else { return }
            
            let rangeX = max(maxX - minX, 0.01)
            let rangeY = max(maxY - minY, 0.01)
            let margin = 0.1 * s
            let drawW = s - margin * 2
            let drawH = s - margin * 2
            
            // Draw connection lines
            for conn in constellation.validConnections {
                guard conn.0 < constellation.stars.count,
                      conn.1 < constellation.stars.count else { continue }
                let s1 = constellation.stars[conn.0]
                let s2 = constellation.stars[conn.1]
                
                let x1 = margin + (s1.normalizedPosition.x - minX) / rangeX * drawW
                let y1 = margin + (s1.normalizedPosition.y - minY) / rangeY * drawH
                let x2 = margin + (s2.normalizedPosition.x - minX) / rangeX * drawW
                let y2 = margin + (s2.normalizedPosition.y - minY) / rangeY * drawH
                
                var path = Path()
                path.move(to: CGPoint(x: x1, y: y1))
                path.addLine(to: CGPoint(x: x2, y: y2))
                ctx.stroke(path, with: .color(.white.opacity(0.4)), lineWidth: 0.8)
            }
            
            // Draw stars
            for star in constellation.stars {
                let x = margin + (star.normalizedPosition.x - minX) / rangeX * drawW
                let y = margin + (star.normalizedPosition.y - minY) / rangeY * drawH
                let r: CGFloat = star.isAnchor ? 2.5 : 1.8
                
                ctx.fill(
                    Path(ellipseIn: CGRect(x: x - r, y: y - r, width: r * 2, height: r * 2)),
                    with: .color(star.isAnchor ? .zenithGold : .white)
                )
            }
        }
    }
}

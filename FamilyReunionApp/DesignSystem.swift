import SwiftUI

extension ShapeStyle where Self == Color {
    static var crestCrimson: Color { Color(red: 0.62, green: 0.11, blue: 0.20) }
    static var crestGold: Color { Color(red: 0.84, green: 0.66, blue: 0.31) }
    static var crestNavy: Color { Color(red: 0.08, green: 0.13, blue: 0.24) }
    static var crestPorcelain: Color { Color(red: 0.97, green: 0.96, blue: 0.93) }
    static var crestInk: Color { Color(red: 0.14, green: 0.13, blue: 0.12) }
    static var crestMist: Color { Color(red: 0.91, green: 0.93, blue: 0.95) }
    static var crestRose: Color { Color(red: 0.95, green: 0.87, blue: 0.89) }
}

extension AvatarTone {
    var color: Color {
        switch self {
        case .crimson:
            .crestCrimson
        case .gold:
            .crestGold
        case .navy:
            .crestNavy
        case .mist:
            .crestMist
        case .rose:
            .crestRose
        }
    }

    var foreground: Color {
        switch self {
        case .gold, .mist, .rose:
            .crestInk
        case .crimson, .navy:
            .white
        }
    }
}

enum CrestSpacing {
    static let xs: CGFloat = 6
    static let sm: CGFloat = 10
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
}

enum CrestRadius {
    static let sm: CGFloat = 12
    static let md: CGFloat = 18
    static let lg: CGFloat = 28
}

enum CrestSurface {
    case mist
    case gold
    case white
    case rose

    var background: Color {
        switch self {
        case .mist:
            .crestMist.opacity(0.45)
        case .gold:
            .crestGold.opacity(0.14)
        case .white:
            .white.opacity(0.68)
        case .rose:
            .crestRose.opacity(0.45)
        }
    }
}

struct PorcelainBackground: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                LinearGradient(
                    colors: [.crestPorcelain, .crestMist.opacity(0.55), .crestPorcelain],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
    }
}

extension View {
    func porcelainBackground() -> some View {
        modifier(PorcelainBackground())
    }
}

struct CrestCardStyle: ViewModifier {
    var background: Color = .white.opacity(0.86)

    func body(content: Content) -> some View {
        content
            .padding(CrestSpacing.md)
            .background(background)
            .clipShape(RoundedRectangle(cornerRadius: CrestRadius.lg, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: CrestRadius.lg, style: .continuous)
                    .stroke(.white.opacity(0.65), lineWidth: 1)
            )
            .shadow(color: .crestNavy.opacity(0.08), radius: 16, x: 0, y: 8)
    }
}

extension View {
    func crestCard(background: Color = .white.opacity(0.86)) -> some View {
        modifier(CrestCardStyle(background: background))
    }
}

struct CrestInsetStyle: ViewModifier {
    var surface: CrestSurface = .white

    func body(content: Content) -> some View {
        content
            .padding()
            .background(surface.background)
            .clipShape(RoundedRectangle(cornerRadius: CrestRadius.md, style: .continuous))
    }
}

extension View {
    func crestInset(_ surface: CrestSurface = .white) -> some View {
        modifier(CrestInsetStyle(surface: surface))
    }
}

struct PrimaryCrestButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, CrestSpacing.md)
            .padding(.vertical, 14)
            .foregroundStyle(.white)
            .background(configuration.isPressed ? Color.crestNavy : Color.crestCrimson)
            .clipShape(RoundedRectangle(cornerRadius: CrestRadius.md, style: .continuous))
    }
}

struct SecondaryCrestButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, CrestSpacing.md)
            .padding(.vertical, 14)
            .foregroundStyle(configuration.isPressed ? .white : .crestCrimson)
            .background(configuration.isPressed ? Color.crestCrimson : Color.white.opacity(0.7))
            .overlay(
                RoundedRectangle(cornerRadius: CrestRadius.md, style: .continuous)
                    .stroke(.crestCrimson.opacity(0.35), lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: CrestRadius.md, style: .continuous))
    }
}

struct CrestFieldChrome: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(.horizontal, CrestSpacing.sm)
            .padding(.vertical, 12)
            .background(.white.opacity(0.76))
            .overlay(
                RoundedRectangle(cornerRadius: CrestRadius.sm, style: .continuous)
                    .stroke(.crestNavy.opacity(0.1), lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: CrestRadius.sm, style: .continuous))
    }
}

extension View {
    func crestFieldChrome() -> some View {
        modifier(CrestFieldChrome())
    }
}

import SwiftUI
import MaterialUIKit

enum DemoPalette: String, CaseIterable, Hashable, Identifiable {
    case ocean = "Ocean"
    case ember = "Ember"
    case forest = "Forest"

    var id: Self { self }

    var title: String { rawValue }

    var subtitle: String {
        switch self {
        case .ocean:
            return "Calm product review"
        case .ember:
            return "Launch urgency"
        case .forest:
            return "Ops clarity"
        }
    }

    var configuration: MUIKitConfiguration {
        var configuration = MUIKitConfiguration()
        configuration.colorScheme = colorScheme
        configuration.cornerRadius = cornerRadius
        configuration.contentPadding = 18
        configuration.verticalStackSpacing = 14
        configuration.horizontalStackSpacing = 12
        configuration.borderWidth = borderWidth
        configuration.hapticFeedbackIntensity = 0.5
        return configuration
    }

    private var cornerRadius: CGFloat {
        switch self {
        case .ocean:
            return 20
        case .ember:
            return 24
        case .forest:
            return 18
        }
    }

    private var borderWidth: CGFloat {
        switch self {
        case .ocean:
            return 1
        case .ember:
            return 1.2
        case .forest:
            return 1
        }
    }

    private var colorScheme: DemoColorScheme {
        switch self {
        case .ocean:
            return DemoColorScheme(
                accent: Color(red: 0.08, green: 0.42, blue: 0.79),
                tonal: Color(red: 0.90, green: 0.95, blue: 1.00),
                onError: Color(red: 0.70, green: 0.21, blue: 0.24),
                primaryBackground: Color(red: 0.96, green: 0.98, blue: 1.00),
                secondaryBackground: Color(red: 0.90, green: 0.94, blue: 0.98),
                tertiaryBackground: Color(red: 0.84, green: 0.90, blue: 0.96),
                highlight: Color(red: 0.08, green: 0.42, blue: 0.79),
                primaryTitle: Color(red: 0.12, green: 0.18, blue: 0.24),
                secondaryTitle: Color(red: 0.36, green: 0.43, blue: 0.50),
                separator: Color(red: 0.67, green: 0.76, blue: 0.84),
                outline: Color(red: 0.41, green: 0.53, blue: 0.66),
                onDisabled: Color(red: 0.47, green: 0.56, blue: 0.65)
            )
        case .ember:
            return DemoColorScheme(
                accent: Color(red: 0.77, green: 0.32, blue: 0.12),
                tonal: Color(red: 1.00, green: 0.93, blue: 0.88),
                onError: Color(red: 0.74, green: 0.18, blue: 0.21),
                primaryBackground: Color(red: 1.00, green: 0.98, blue: 0.96),
                secondaryBackground: Color(red: 0.98, green: 0.92, blue: 0.88),
                tertiaryBackground: Color(red: 0.95, green: 0.86, blue: 0.80),
                highlight: Color(red: 0.77, green: 0.32, blue: 0.12),
                primaryTitle: Color(red: 0.24, green: 0.15, blue: 0.11),
                secondaryTitle: Color(red: 0.46, green: 0.33, blue: 0.26),
                separator: Color(red: 0.82, green: 0.66, blue: 0.56),
                outline: Color(red: 0.62, green: 0.43, blue: 0.30),
                onDisabled: Color(red: 0.55, green: 0.43, blue: 0.36)
            )
        case .forest:
            return DemoColorScheme(
                accent: Color(red: 0.12, green: 0.48, blue: 0.32),
                tonal: Color(red: 0.90, green: 0.97, blue: 0.93),
                onError: Color(red: 0.69, green: 0.15, blue: 0.25),
                primaryBackground: Color(red: 0.96, green: 0.99, blue: 0.97),
                secondaryBackground: Color(red: 0.90, green: 0.95, blue: 0.92),
                tertiaryBackground: Color(red: 0.83, green: 0.90, blue: 0.86),
                highlight: Color(red: 0.12, green: 0.48, blue: 0.32),
                primaryTitle: Color(red: 0.10, green: 0.19, blue: 0.15),
                secondaryTitle: Color(red: 0.31, green: 0.41, blue: 0.36),
                separator: Color(red: 0.63, green: 0.75, blue: 0.68),
                outline: Color(red: 0.36, green: 0.54, blue: 0.45),
                onDisabled: Color(red: 0.40, green: 0.54, blue: 0.47)
            )
        }
    }
}

struct DemoColorScheme: MUIKitColorScheme {
    var accent: Color
    var tonal: Color
    var onError: Color
    var primaryBackground: Color
    var secondaryBackground: Color
    var tertiaryBackground: Color
    var highlight: Color
    var primaryTitle: Color
    var secondaryTitle: Color
    var separator: Color
    var outline: Color
    var onDisabled: Color
}

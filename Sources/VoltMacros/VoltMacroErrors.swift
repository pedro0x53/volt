import SwiftDiagnostics

enum VoltMacroError: String, DiagnosticMessage {
    case notNamedDecl
    case notAVariable

    case missingChargeType
    case missingChargeDefault

    case missingStringArgument

    var identifier: String { self.rawValue }
    var diagnosticID: MessageID { MessageID(domain: "VoltMacro", id: self.identifier) }
    var severity: DiagnosticSeverity { .error }

    var message: String {
        switch self {
        case .notNamedDecl:
            return "Macro can only be applied to top-level named declarations"
        case .notAVariable:
            return "@Charge can only be applied to variables"
        case .missingChargeType:
            return "@Charge requires an explicit type annotation, e.g. `@Charge var apiClient: APIClient = ...`"
        case .missingChargeDefault:
            return "@Charge requires an initializer expression to use as the BatteryCell defaultValue, e.g. `@Charge var apiClient: APIClient = DefaultAPIClient()`"
        case .missingStringArgument:
            return "Macro requires a string literal argument"
        }
    }
}

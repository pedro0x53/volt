import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import SwiftDiagnostics

struct ChargerMacro: MemberMacro, ExtensionMacro {
    static func expansion(
        of node: AttributeSyntax,
        providingMembersOf declaration: some DeclGroupSyntax,
        conformingTo protocols: [TypeSyntax],
        in context: some MacroExpansionContext
    ) throws -> [DeclSyntax] {
        [DeclSyntax("public init() {}")]
    }

    static func expansion(
        of node: AttributeSyntax,
        attachedTo declaration: some DeclGroupSyntax,
        providingExtensionsOf type: some TypeSyntaxProtocol,
        conformingTo protocols: [TypeSyntax],
        in context: some MacroExpansionContext
    ) throws -> [ExtensionDeclSyntax] {
        guard let nameDecl = declaration.asProtocol(NamedDeclSyntax.self),
              let extensionDecl = try? ExtensionDeclSyntax("extension \(raw: nameDecl.name): ChargerSchema {}")
        else {
            context.diagnose(Diagnostic(node: Syntax(node), message: VoltMacroError.notNamedDecl))
             return []
        }

        return [extensionDecl]
    }
}

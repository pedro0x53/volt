/// Marks a class as a ``ChargerSchema`` dependency container.
///
/// Apply `@Charger` to a class to automatically synthesize its ``ChargerSchema`` conformance
/// and a `public init()`. This is the preferred way to define a custom container.
///
/// ```swift
/// @Charger
/// final class AppContainer {
///     @Charge var apiClient: APIClient = DefaultAPIClient()
///     @Charge var analytics: Analytics = DefaultAnalytics()
/// }
/// ```
///
/// - Note: `@Charger` can only be applied to named type declarations (classes, structs, enums).
@attached(member, names: arbitrary)
@attached(extension, conformances: ChargerSchema)
public macro Charger() = #externalMacro(module: "VoltMacros", type: "ChargerMacro")

/// Registers a dependency inside a ``ChargerSchema`` container.
///
/// Apply `@Charge` to a property inside a ``ChargerSchema``-conforming class to register it
/// as a dependency. The macro generates a private ``BatteryCell`` key type and wires up
/// the get/set accessors backed by the container's thread-safe subscript.
///
/// An explicit type annotation and a default value are both required:
///
/// ```swift
/// @Charger
/// final class AppContainer {
///     @Charge var apiClient: APIClient = DefaultAPIClient()
///     @Charge var analytics: Analytics = DefaultAnalytics()
/// }
/// ```
///
/// - Note: `@Charge` can only be applied to stored variable declarations.
@attached(accessor)
@attached(peer, names: arbitrary)
public macro Charge() = #externalMacro(module: "VoltMacros", type: "ChargeMacro")

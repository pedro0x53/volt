/// A property wrapper that reads a dependency from a ``ChargerSchema`` container.
///
/// Apply `@Discharge` to properties in workers, services, mediators, or facades that need
/// a dependency. The value is resolved from the container at the point of access.
///
/// When using the default ``Battery`` container, pass the key path directly:
///
/// ```swift
/// final class ProfileService {
///     @Discharge(\.apiClient) var apiClient: APIClient
/// }
/// ```
///
/// When using a custom container, pass the container type explicitly:
///
/// ```swift
/// final class OrderMediator {
///     @Discharge(AppContainer.self, \.apiClient) var apiClient: APIClient
///     @Discharge(AppContainer.self, \.analytics) var analytics: Analytics
/// }
/// ```
@propertyWrapper
public struct Discharge<Charger, Value> where Charger: ChargerSchema {

    private let keyPath: KeyPath<Charger, Value>

    /// Creates a `Discharge` wrapper bound to a key path on the default ``Battery`` container.
    ///
    /// - Parameter keyPath: A key path to a dependency declared on `Battery`.
    public init(_ keyPath: KeyPath<Battery, Value>) where Charger == Battery {
        self.keyPath = keyPath
    }

    /// Creates a `Discharge` wrapper bound to a key path on a custom container.
    ///
    /// - Parameters:
    ///   - charger: The container type to resolve the dependency from.
    ///   - keyPath: A key path to a dependency declared on that container.
    public init(_ charger: Charger.Type, _ keyPath: KeyPath<Charger, Value>) {
        self.keyPath = keyPath
    }

    /// The resolved dependency value, read from the container on each access.
    public var wrappedValue: Value {
        Charger()[keyPath: keyPath]
    }
}

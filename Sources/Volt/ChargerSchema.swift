import Foundation

/// A dependency injection container.
///
/// `ChargerSchema` is the protocol that backs every Volt container. The preferred way to
/// adopt it is via the ``Charger()`` macro, which synthesizes the conformance and a
/// `public init()` automatically. Use ``Charge()`` to declare dependencies inside the container.
///
/// ```swift
/// @Charger
/// final class AppContainer {
///     @Charge var apiClient: APIClient = DefaultAPIClient()
///     @Charge var analytics: Analytics = DefaultAnalytics()
/// }
/// ```
///
/// All reads and writes are thread-safe — reads are synchronous and writes use a barrier
/// over a shared concurrent queue.
public protocol ChargerSchema: Sendable, AnyObject {
    init()
}

public extension ChargerSchema {

    /// Accesses a dependency directly via its ``BatteryCell`` key type.
    ///
    /// This subscript is the underlying storage mechanism used by ``Charge()`` and ``Discharge``.
    /// Prefer those over accessing this subscript directly.
    ///
    /// - Note: This overload uses `asyncUnsafe` for non-`Sendable` values and requires iOS 17+.
    @available(iOS 17.0, *)
    static subscript<Cell: BatteryCell>(_ cell: Cell.Type) -> Cell.Value {
        get {
            DispatchQueue.battery.sync { return cell.wrappedValue }
        }
        set {
            DispatchQueue.battery.asyncUnsafe(flags: .barrier) {
                cell.wrappedValue = newValue
            }
        }
    }

    /// Accesses a dependency directly via its ``BatteryCell`` key type.
    ///
    /// This subscript is the underlying storage mechanism used by ``Charge()`` and ``Discharge``.
    /// Prefer those over accessing this subscript directly.
    ///
    /// - Note: This overload requires `Cell` and its `Value` to be `Sendable`.
    static subscript<Cell: BatteryCell & Sendable>(_ cell: Cell.Type) -> Cell.Value where Cell.Value: Sendable {
        get {
            DispatchQueue.battery.sync { return cell.wrappedValue }
        }
        set {
            DispatchQueue.battery.async(flags: .barrier) {
                cell.wrappedValue = newValue
            }
        }
    }

    /// Registers or overrides a dependency in the container.
    ///
    /// Use this in tests to swap in a mock before exercising the code under test.
    ///
    /// ```swift
    /// func setUp() {
    ///     AppContainer.charge(\.apiClient, MockAPIClient())
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - keyPath: A writable key path to the dependency property.
    ///   - value: The value to store.
    static func charge<Value>(_ keyPath: WritableKeyPath<Self, Value>, _ value: Value) {
        var instance = Self()
        instance[keyPath: keyPath] = value
    }

    /// Retrieves a dependency from the container.
    ///
    /// Use this in tests to inspect the current value of a dependency.
    ///
    /// ```swift
    /// let client = AppContainer.discharge(\.apiClient)
    /// ```
    ///
    /// - Parameter keyPath: A key path to the dependency property.
    /// - Returns: The current value stored for that dependency.
    static func discharge<Value>(_ keyPath: KeyPath<Self, Value>) -> Value {
        Self()[keyPath: keyPath]
    }
}

extension DispatchQueue {
    static let battery: DispatchQueue = .init(label: "studio.x53.volt.battery", attributes: .concurrent)
}

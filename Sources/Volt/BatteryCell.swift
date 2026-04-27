/// The storage key for a single dependency inside a ``ChargerSchema``.
///
/// Each dependency declared with ``Charge()`` generates a private type that conforms to
/// `BatteryCell`. The cell holds the dependency value as a `static var`, which the
/// ``ChargerSchema`` subscript reads and writes in a thread-safe manner.
///
/// You never conform to `BatteryCell` directly — ``Charge()`` handles that for you.
public protocol BatteryCell {

    /// The type of the value stored in this cell.
    associatedtype Value

    /// The stored dependency value.
    static var wrappedValue: Value { get set }
}

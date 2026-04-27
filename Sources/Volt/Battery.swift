/// A ready-to-use dependency container.
///
/// `Battery` is a concrete ``ChargerSchema`` you can use without defining your own container class.
/// Extend it to register dependencies with ``Charge()``:
///
/// ```swift
/// extension Battery {
///     @Charge var apiClient: APIClient = DefaultAPIClient()
/// }
/// ```
public final class Battery: ChargerSchema {
    public init() {}
}

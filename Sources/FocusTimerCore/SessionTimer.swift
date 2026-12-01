import Foundation

/// Countdown state for a single session. Use one nondecreasing time source
/// for all calls (for example, ProcessInfo.processInfo.systemUptime).
public struct SessionTimer: Sendable {
    private enum State: Sendable {
        case idle
        case running(started: TimeInterval, deadline: TimeInterval)
        case paused(remaining: TimeInterval)
        case completed
    }
    private var state: State = .idle

    public init() {}

    /// Starts or replaces the session. Invalid inputs leave the state unchanged.
    @discardableResult
    public mutating func start(seconds: TimeInterval, at now: TimeInterval) -> Bool {
        guard seconds.isFinite, seconds > 0, now.isFinite,
              (now + seconds).isFinite, now + seconds > now else { return false }
        state = .running(started: now, deadline: now + seconds)
        return true
    }

    /// Returns nil before start or after reset; zero means the session ended.
    public func remaining(at now: TimeInterval) -> TimeInterval? {
        guard now.isFinite else { return nil }
        switch state {
        case .idle: return nil
        case let .running(started, deadline): return max(0, deadline - max(now, started))
        case let .paused(remaining): return remaining
        case .completed: return 0
        }
    }

    public mutating func pause(at now: TimeInterval) {
        guard case .running = state, let left = remaining(at: now) else { return }
        state = left > 0 ? .paused(remaining: left) : .completed
    }

    public mutating func resume(at now: TimeInterval) {
        guard case let .paused(remaining) = state else { return }
        start(seconds: remaining, at: now)
    }

    public mutating func reset() { state = .idle }
}

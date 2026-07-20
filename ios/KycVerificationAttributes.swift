import ActivityKit
import Foundation

struct KycVerificationAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic values that change during activity updates
        var currentStep: String
        var stepIndex: Int
        var totalSteps: Int
        var stepLabel: String
        var estimatedSecondsRemaining: Int
        var isComplete: Bool
        var isApproved: Bool?
    }

    // Static properties that do NOT change
    var userName: String
    var idType: String
    var sessionId: String
}

import Foundation
import ActivityKit

@objc class KycActivityManager: NSObject {
    @objc static let shared = KycActivityManager()
    
    private var activeActivity: Any? = nil
    
    private override init() {
        super.init()
    }
    
    @objc func areActivitiesEnabled() -> Bool {
        if #available(iOS 16.2, *) {
            return ActivityAuthorizationInfo().areActivitiesEnabled
        }
        return false
    }
    
    @objc func startVerification(
        sessionId: String,
        userName: String,
        idType: String,
        currentStep: String,
        stepIndex: Int,
        totalSteps: Int,
        stepLabel: String,
        estimatedSecondsRemaining: Int
    ) {
        guard areActivitiesEnabled() else { return }
        
        if #available(iOS 16.2, *) {
            endAllActiveActivities()
            
            let attributes = KycVerificationAttributes(
                userName: userName,
                idType: idType,
                sessionId: sessionId
            )
            
            let initialState = KycVerificationAttributes.ContentState(
                currentStep: currentStep,
                stepIndex: stepIndex,
                totalSteps: totalSteps,
                stepLabel: stepLabel,
                estimatedSecondsRemaining: estimatedSecondsRemaining,
                isComplete: false,
                isApproved: nil
            )
            
            do {
                let content = ActivityContent(state: initialState, staleDate: Date().addingTimeInterval(120))
                let activity = try Activity.request(
                    attributes: attributes,
                    content: content,
                    pushType: nil
                )
                self.activeActivity = activity
                print("Started Live Activity: \(activity.id)")
            } catch {
                print("Failed to start Live Activity: \(error.localizedDescription)")
            }
        }
    }
    
    @objc func updateVerification(
        currentStep: String,
        stepIndex: Int,
        totalSteps: Int,
        stepLabel: String,
        estimatedSecondsRemaining: Int
    ) {
        guard areActivitiesEnabled() else { return }
        
        if #available(iOS 16.2, *) {
            let updatedState = KycVerificationAttributes.ContentState(
                currentStep: currentStep,
                stepIndex: stepIndex,
                totalSteps: totalSteps,
                stepLabel: stepLabel,
                estimatedSecondsRemaining: estimatedSecondsRemaining,
                isComplete: false,
                isApproved: nil
            )
            
            Task {
                let content = ActivityContent(state: updatedState, staleDate: Date().addingTimeInterval(120))
                if let activity = activeActivity as? Activity<KycVerificationAttributes> {
                    await activity.update(content)
                    print("Updated Live Activity pointer: \(activity.id) to step \(stepIndex)")
                } else {
                    for activity in Activity<KycVerificationAttributes>.activities {
                        await activity.update(content)
                        self.activeActivity = activity
                        break
                    }
                }
            }
        }
    }
    
    @objc func endVerification(sessionId: String, approved: Bool) {
        guard areActivitiesEnabled() else { return }
        
        if #available(iOS 16.2, *) {
            Task {
                let finalState = KycVerificationAttributes.ContentState(
                    currentStep: approved ? "Approved" : "Rejected",
                    stepIndex: 6,
                    totalSteps: 6,
                    stepLabel: approved ? "Identity verified successfully" : "Verification unsuccessful",
                    estimatedSecondsRemaining: 0,
                    isComplete: true,
                    isApproved: approved
                )
                
                let content = ActivityContent(state: finalState, staleDate: nil)
                let activitiesToEnd = Activity<KycVerificationAttributes>.activities
                for activity in activitiesToEnd {
                    if activity.attributes.sessionId == sessionId || sessionId.isEmpty {
                        let dismissalPolicy: ActivityUIDismissalPolicy = .after(Date().addingTimeInterval(15))
                        await activity.end(content, dismissalPolicy: dismissalPolicy)
                        print("Ended Live Activity: \(activity.id)")
                    }
                }
                self.activeActivity = nil
            }
        }
    }
    
    @objc func endAllActiveActivities() {
        if #available(iOS 16.2, *) {
            Task {
                for activity in Activity<KycVerificationAttributes>.activities {
                    await activity.end(nil, dismissalPolicy: .immediate)
                }
                self.activeActivity = nil
            }
        }
    }
}

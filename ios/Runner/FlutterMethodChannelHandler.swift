import Foundation
import Flutter

class FlutterMethodChannelHandler: NSObject {
    private let channel: FlutterMethodChannel
    
    init(messenger: FlutterBinaryMessenger) {
        self.channel = FlutterMethodChannel(name: "com.example.kycverify/verification", binaryMessenger: messenger)
        super.init()
        self.channel.setMethodCallHandler { [weak self] (call, result) in
            self?.handle(call, result: result)
        }
    }
    
    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "startVerification":
            guard let args = call.arguments as? [String: Any],
                  let sessionId = args["sessionId"] as? String,
                  let userName = args["userName"] as? String,
                  let idType = args["idType"] as? String,
                  let currentStep = args["currentStep"] as? String,
                  let stepIndex = args["stepIndex"] as? Int,
                  let totalSteps = args["totalSteps"] as? Int else {
                result(FlutterError(code: "INVALID_ARGUMENTS", message: "Missing arguments for startVerification", details: nil))
                return
            }
            
            let info = getStepLabelAndEta(currentStep: currentStep, stepIndex: stepIndex)
            KycActivityManager.shared.startVerification(
                sessionId: sessionId,
                userName: userName,
                idType: idType,
                currentStep: currentStep,
                stepIndex: stepIndex,
                totalSteps: totalSteps,
                stepLabel: info.label,
                estimatedSecondsRemaining: info.eta
            )
            result(nil)
            
        case "updateVerification":
            guard let args = call.arguments as? [String: Any],
                  let currentStep = args["currentStep"] as? String,
                  let stepIndex = args["stepIndex"] as? Int,
                  let totalSteps = args["totalSteps"] as? Int else {
                result(FlutterError(code: "INVALID_ARGUMENTS", message: "Missing arguments for updateVerification", details: nil))
                return
            }
            
            let info = getStepLabelAndEta(currentStep: currentStep, stepIndex: stepIndex)
            KycActivityManager.shared.updateVerification(
                currentStep: currentStep,
                stepIndex: stepIndex,
                totalSteps: totalSteps,
                stepLabel: info.label,
                estimatedSecondsRemaining: info.eta
            )
            result(nil)
            
        case "endVerification":
            guard let args = call.arguments as? [String: Any],
                  let sessionId = args["sessionId"] as? String,
                  let approved = args["approved"] as? Bool else {
                result(FlutterError(code: "INVALID_ARGUMENTS", message: "Missing arguments for endVerification", details: nil))
                return
            }
            
            KycActivityManager.shared.endVerification(sessionId: sessionId, approved: approved)
            result(nil)
            
        default:
            result(FlutterMethodNotImplemented)
        }
    }
    
    private func getStepLabelAndEta(currentStep: String, stepIndex: Int) -> (label: String, eta: Int) {
        switch currentStep {
        case "submitted":
            return ("ID captured and queued", 15)
        case "queryingCentralDb":
            return ("Checking the ID against the registry", 12)
        case "identityRetrieved":
            return ("Reviewing the retrieved identity data", 9)
        case "watchlistScreening":
            return ("PEP, sanctions, and police database checks", 6)
        case "biometricVerification":
            return ("Matching face with the reference photo", 3)
        case "riskAssessment":
            return ("Synthesizing the final compliance score", 1)
        default:
            return ("Processing...", 0)
        }
    }
}

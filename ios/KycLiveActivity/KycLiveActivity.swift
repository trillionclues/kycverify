import ActivityKit
import WidgetKit
import SwiftUI

struct KycLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: KycVerificationAttributes.self) { context in
            // Lock Screen UI
            KycLiveActivityView(context: context)
        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI
                DynamicIslandExpandedRegion(.leading) {
                    HStack {
                        Image(systemName: "shield.righthalf.filled")
                            .foregroundColor(Color(red: 247/255, green: 166/255, blue: 0/255))
                            .font(.title2)
                        Text("KYC Verify")
                            .font(.headline)
                            .foregroundColor(.white)
                    }
                    .padding(.leading, 8)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Step \(context.state.stepIndex)/\(context.state.totalSteps)")
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .foregroundColor(Color(red: 247/255, green: 166/255, blue: 0/255))
                        .padding(.trailing, 8)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    VStack(alignment: .leading, spacing: 8) {
                        // Current step and progress bar
                        Text(context.state.stepLabel)
                            .font(.footnote)
                            .foregroundColor(.white.opacity(0.9))
                        
                        // Progress bar
                        KycProgressBar(
                            index: context.state.stepIndex,
                            total: context.state.totalSteps,
                            isComplete: context.state.isComplete,
                            isApproved: context.state.isApproved
                        )
                        
                        HStack {
                            Text(context.attributes.userName)
                                .font(.caption2)
                                .foregroundColor(.white.opacity(0.6))
                            Spacer()
                            if context.state.isComplete {
                                Text(context.state.isApproved == true ? "Approved" : "Rejected")
                                    .font(.caption2)
                                    .fontWeight(.bold)
                                    .foregroundColor(context.state.isApproved == true ? .green : .red)
                            } else {
                                Text("Est: \(context.state.estimatedSecondsRemaining)s remaining")
                                    .font(.caption2)
                                    .foregroundColor(.white.opacity(0.6))
                            }
                        }
                    }
                    .padding(.horizontal, 10)
                    .padding(.bottom, 6)
                }
            } compactLeading: {
                Image(systemName: "shield.fill")
                    .foregroundColor(Color(red: 247/255, green: 166/255, blue: 0/255))
            } compactTrailing: {
                Text("\(context.state.stepIndex)/\(context.state.totalSteps)")
                    .font(.caption2)
                    .fontWeight(.bold)
                    .foregroundColor(Color(red: 247/255, green: 166/255, blue: 0/255))
            } minimal: {
                Image(systemName: "shield.fill")
                    .foregroundColor(Color(red: 247/255, green: 166/255, blue: 0/255))
            }
        }
    }
}

// SwiftUI ProgressBar component
struct KycProgressBar: View {
    let index: Int
    let total: Int
    let isComplete: Bool
    let isApproved: Bool?

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                // Background track
                Capsule()
                    .fill(Color.white.opacity(0.15))
                    .frame(height: 6)
                
                // Foreground fill
                Capsule()
                    .fill(fillColor)
                    .frame(width: fillWidth(in: geometry.size.width), height: 6)
            }
        }
        .frame(height: 6)
    }

    private var fillColor: Color {
        if isComplete {
            return isApproved == true ? Color.green : Color.red
        }
        return Color(red: 247/255, green: 166/255, blue: 0/255) // Bybit Amber
    }

    private func fillWidth(in totalWidth: CGFloat) -> CGFloat {
        if isComplete {
            return totalWidth
        }
        let percentage = CGFloat(index) / CGFloat(total)
        return totalWidth * min(max(percentage, 0.05), 1.0)
    }
}

// Lock Screen / Notification view
struct KycLiveActivityView: View {
    let context: ActivityViewContext<KycVerificationAttributes>

    var body: some View {
        VStack(spacing: 12) {
            // Top Row
            HStack {
                HStack(spacing: 6) {
                    Image(systemName: "checkmark.shield.fill")
                        .foregroundColor(accentColor)
                    Text("Identity Verification")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                }
                Spacer()
                
                Text(context.state.currentStep.uppercased())
                    .font(.system(size: 11, weight: .black))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(accentColor.opacity(0.15))
                    .cornerRadius(6)
                    .foregroundColor(accentColor)
            }
            
            // Middle section: Step details & progress bar
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(context.state.stepLabel)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.white.opacity(0.9))
                    Spacer()
                    Text("Step \(context.state.stepIndex) of \(context.state.totalSteps)")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white.opacity(0.7))
                }
                
                KycProgressBar(
                    index: context.state.stepIndex,
                    total: context.state.totalSteps,
                    isComplete: context.state.isComplete,
                    isApproved: context.state.isApproved
                )
            }
            
            // Bottom section: User metadata
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("APPLICANT")
                        .font(.system(size: 8, weight: .bold))
                        .foregroundColor(.white.opacity(0.4))
                    Text(context.attributes.userName)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white)
                }
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 2) {
                    Text("DOCUMENT")
                        .font(.system(size: 8, weight: .bold))
                        .foregroundColor(.white.opacity(0.4))
                    Text(context.attributes.idType)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 2) {
                    Text(context.state.isComplete ? "STATUS" : "TIME REMAINING")
                        .font(.system(size: 8, weight: .bold))
                        .foregroundColor(.white.opacity(0.4))
                    if context.state.isComplete {
                        Text(context.state.isApproved == true ? "Approved" : "Rejected")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(context.state.isApproved == true ? .green : .red)
                    } else {
                        Text("~\(context.state.estimatedSecondsRemaining)s")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
            }
            .padding(.top, 4)
        }
        .padding(16)
        .background(Color(red: 22/255, green: 22/255, blue: 26/255)) // Dark Bybit style background
    }

    private var accentColor: Color {
        if context.state.isComplete {
            return context.state.isApproved == true ? Color.green : Color.red
        }
        return Color(red: 247/255, green: 166/255, blue: 0/255) // Bybit Amber
    }
}

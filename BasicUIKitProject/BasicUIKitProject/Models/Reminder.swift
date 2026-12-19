import Foundation


struct Reminder{
    var title: String
    var duedate: Date
    var notes: String? = nil
    var isComplete: Bool = false
    
    //memberwise initializer will be created by the compiler
}

#if DEBUG
//to store sample reminder data
extension Reminder{
    static var sampleData = [
        Reminder(
            title: "Submit reimbursement report", duedate: Date().addingTimeInterval(800.0),
            notes: "Don't forget about taxi receipts"),
        Reminder(
            title: "Code review", duedate: Date().addingTimeInterval(1400.0),
            notes: "Check tech specs in shared folder", isComplete: true),
        Reminder(
            title: "Pick up new contacts", duedate: Date().addingTimeInterval(2400.0),
            notes: "Optometrist closes at 6:00PM"),
        Reminder(
            title: "Add notes to retrospective", duedate: Date().addingTimeInterval(3200.0),
            notes: "Collaborate with project manager", isComplete: true),
        Reminder(
            title: "Interview new project manager candidate", duedate: Date().addingTimeInterval(6000.0),
            notes: "Review portfolio"),
        Reminder(
            title: "Mock up onboarding experience", duedate: Date().addingTimeInterval(72000.0),
            notes: "Think Diffrent"),
        Reminder(
            title: "Review usage analytics", duedate: Date().addingTimeInterval(83000.0),
        notes: "Dicuss trends with management"),
        Reminder(
            title: "Confirm group reservation", duedate: Date().addingTimeInterval(92500.0),
            notes: "Ask about apce heaters"),
        Reminder(
            title: "Add beta testers to TestFilght", duedate: Date().addingTimeInterval(101000.0),
            notes: "v0.9 out Friday")
        
    ]
}
#endif

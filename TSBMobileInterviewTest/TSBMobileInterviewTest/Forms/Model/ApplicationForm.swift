//
//  ApplicationForm.swift
//  TSBMobileInterviewTest
//
//  Created by Navaldeep Kaur on 04/10/25.
//

import Foundation


struct ApplicationForm: Identifiable, Codable {
    let id = UUID()
    
    // Step 1
    var fullName: String = ""
    var email: String = ""
    var phone: String = ""
    var gender: String = ""
    var address: String = ""
    
    // Step 2
    var annualIncome: String = ""
    var loanAmount: String = ""
    var irdNumber: String = ""
    
    // Metadata
    var dateSubmitted: Date = Date()
    
}

extension Date {
    func formattedString() -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium   // e.g., "Oct 4, 2025"
        formatter.timeStyle = .short    // e.g., "2:30 PM"
        return formatter.string(from: self)
    }
}

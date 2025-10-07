//
//  LoanListRow.swift
//  TSBMobileInterviewTest
//
//  Created by Navaldeep Kaur on 07/10/25.
//

import SwiftUI

struct LoanListRow: View {
    let form: ApplicationForm
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(form.fullName)
                .font(.headline)
            Text("Loan Amount: $\(form.loanAmount)")
            Text("Date: \(form.dateSubmitted.formattedString())")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 4)
    }
}

struct LoanListRow_Previews: PreviewProvider {
    static var previews: some View {
        LoanListRow(form: ApplicationForm(fullName: "Naval", email: "n@gmail.com", phone: "5623723", gender: "female", address: "", annualIncome: "562", loanAmount: "10", irdNumber: "7892329", dateSubmitted: Date()))
    }
}

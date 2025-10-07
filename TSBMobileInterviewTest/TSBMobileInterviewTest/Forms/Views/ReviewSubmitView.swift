//
//  ReviewSubmitView.swift
//  TSBMobileInterviewTest
//
//  Created by Navaldeep Kaur on 04/10/25.
//

import SwiftUI

struct ReviewSubmitView: View {
    let form: ApplicationForm
    var onBack: () -> Void
    var onSubmit: () -> Void
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                Text(LoanFormConstant.step3Title)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding(.bottom, 10)
                
                // enter deatil for review
                Group {
                    InfoRow(label: LoanFormConstant.fullName, value: form.fullName)
                    InfoRow(label: LoanFormConstant.email, value: form.email)
                    InfoRow(label: LoanFormConstant.phone, value: form.phone)
                    InfoRow(label: LoanFormConstant.gender, value: form.gender)
                    InfoRow(label: LoanFormConstant.addressLabel, value: form.address)
                    InfoRow(label: LoanFormConstant.annualIncome, value: "$\(form.annualIncome)")
                    InfoRow(label:LoanFormConstant.loanAmountLabel, value: "$\(form.loanAmount)")
                    InfoRow(label: LoanFormConstant.iRDNumber, value: form.irdNumber)
                }
                
                Spacer()
                
                HStack {
                    Button(LoanFormConstant.buttonBack) { onBack() }
                        .buttonStyle(PrimaryButtonStyle())
                    Spacer()
                    Button(LoanFormConstant.buttonSubmit) { onSubmit() }
                        .buttonStyle(PrimaryButtonStyle())
                }
            }
            .padding()
        }
    }
    
    /// Reusable row view
    struct InfoRow: View {
        let label: String
        let value: String
        
        var body: some View {
            HStack {
                Text(label + ":").bold()
                Spacer()
                Text(value.isEmpty ? "—" : value)
            }
        }
    }
}


struct ReviewSubmitView_Previews: PreviewProvider {
    @State static var form = ApplicationForm()
    static var previews: some View {
        ReviewSubmitView(form: form, onBack: {}, onSubmit: {})
    }
}

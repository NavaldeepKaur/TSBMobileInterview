//
//  FinancialInfoView.swift
//  TSBMobileInterviewTest
//
//  Created by Navaldeep Kaur on 04/10/25.
//

import SwiftUI

struct FinancialInfoView: View {
    @ObservedObject var viewModel: FormViewModel
    
    var onNext: () -> Void
    var onBack: () -> Void
    
    @State private var showError = false
    
    var body: some View {
        Form {
            Section(header: Text(LoanFormConstant.step2Title)) {
                TextField(LoanFormConstant.annualIncome, text: $viewModel.form.annualIncome)
                    .keyboardType(.numberPad)
                TextField(LoanFormConstant.loanAmount, text: $viewModel.form.loanAmount)
                    .keyboardType(.numberPad)
                TextField(LoanFormConstant.iRDNumber, text: $viewModel.form.irdNumber)
                    .keyboardType(.numberPad)
                
                // Text for showing validation errors
                Text(viewModel.financialInfoError ?? "")
                    .foregroundColor(.red)
                    .font(.caption)
                
                HStack {
                    Button(LoanFormConstant.buttonBack, action: onBack)
                        .buttonStyle(PrimaryButtonStyle())
                    Spacer()
                    Button(LoanFormConstant.buttonNext) {
                        if viewModel.validateFinancialInfo() {
                            onNext()
                        }
                    }
                    .buttonStyle(PrimaryButtonStyle())
                }
            }
        }
    }
}


struct FinancialInfoView_Previews: PreviewProvider {
    static var previews: some View {
        FinancialInfoView(viewModel: FormViewModel(), onNext: {}, onBack: {})
    }
}

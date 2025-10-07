//
//  PersonalInfoView.swift
//  TSBMobileInterviewTest
//
//  Created by Navaldeep Kaur on 04/10/25.
//

import SwiftUI

struct PersonalInfoView: View {
    @ObservedObject var viewModel: FormViewModel
    
    var onNext: () -> Void
    
    let genders = ["Male", "Female", "Other"]
    
    var body: some View {
        Form {
            Section(header: Text(LoanFormConstant.step1Title)) {
                TextField(LoanFormConstant.fullName, text: $viewModel.form.fullName)
                TextField(LoanFormConstant.emailAddress, text: $viewModel.form.email)
                    .keyboardType(.emailAddress) // Specific keyboard type
                    .autocapitalization(.none) // Prevent auto-capitalization
                TextField(LoanFormConstant.phoneNumber, text: $viewModel.form.phone)
                    .keyboardType(.phonePad)
                
                // Gender with label on top
                VStack(alignment: .leading, spacing: 6) {
                    Text(LoanFormConstant.gender)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    Picker("", selection: $viewModel.form.gender) {
                        ForEach(genders, id: \.self) { gender in
                            Text(gender).tag(gender)
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
                
                TextField(LoanFormConstant.address, text: $viewModel.form.address)
                
                // Text for showing validation errors
                Text(viewModel.personalInfoError ?? "")
                    .foregroundColor(.red)
                    .font(.caption)
                
                Button(LoanFormConstant.buttonNext) {
                    if viewModel.validatePersonalInfo() {
                        onNext()
                    }
                }
                .buttonStyle(PrimaryButtonStyle())
            }
        }
    }
    
}


struct PersonalInfoView_Previews: PreviewProvider {
    static var previews: some View {
        PersonalInfoView(viewModel: FormViewModel(), onNext: {})
    }
}

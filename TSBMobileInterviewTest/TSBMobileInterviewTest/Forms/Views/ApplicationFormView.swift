//
//  ContentView.swift
//  TSBMobileInterviewTest
//
//  Created by Navaldeep Kaur on 04/10/25.
//

import SwiftUI

struct ApplicationFormView: View {
    @ObservedObject var viewModel: FormViewModel
    @Environment(\.presentationMode) private var presentationMode
    
    @State private var currentStep = 1
    let totalSteps = 3
    @State private var showSuccess = false
    
    var body: some View {
        NavigationView {
            VStack {
                // steps indicator view
                StepIndicatorView(currentStep: currentStep, totalSteps: totalSteps)
                
                Spacer()
                
                // loan step View
                switch currentStep {
                case 1:
                    PersonalInfoView(viewModel: viewModel, onNext: { currentStep = 2 })
                case 2:
                    FinancialInfoView(viewModel: viewModel, onNext: { currentStep = 3 },
                                      onBack: { currentStep = 1 })
                case 3:
                    ReviewSubmitView(form: viewModel.form,
                                     onBack: { currentStep = 2 },
                                     onSubmit: {
                                        showSuccess = true
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                            showSuccess = false
                                            // save in userDefault
                                            viewModel.submitForm()
                                            presentationMode.wrappedValue.dismiss()
                                        }
                                     })
                default:
                    EmptyView()
                }
                
                Spacer()
                
            }
            .padding()
            .navigationBarTitle(LoanFormConstant.loanFormTitle, displayMode: .inline)
            .overlay(
                Group {
                    if showSuccess {
                        SuccessView()
                            .transition(.scale)
                            .zIndex(1)
                    }
                }
            )
            .animation(.easeInOut, value: showSuccess)
        }
    }
    
}

struct ApplicationFormView_Previews: PreviewProvider {
    static var previews: some View {
        ApplicationFormView(viewModel: FormViewModel())
    }
}

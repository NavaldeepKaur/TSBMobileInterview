//
//  SavedFormsListView.swift
//  TSBMobileInterviewTest
//
//  Created by Navaldeep Kaur on 04/10/25.
//

import SwiftUI

struct SavedFormsListView: View {
    @ObservedObject var viewModel: FormViewModel
    @State private var showApplyLoan = false
    
    
    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 20) {
                
                //Apply for Loan Button
                Button(action: {
                    showApplyLoan.toggle()
                }) {
                    VStack(spacing: 16) {
                        Image(systemName: "creditcard")
                            .font(.system(size: 40))
                            .foregroundColor(.blue)
                        
                        Text(LoanFormConstant.applyForLoan)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(20)
                }
                .frame(height: 180)
                .padding(.horizontal)
                .sheet(isPresented: $showApplyLoan) {
                    ApplicationFormView(viewModel: viewModel)
                }
                
                // Applied Applications List
                Text(LoanFormConstant.loanListTitle)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding(.horizontal)
                
                // no data text
                if viewModel.savedForms.isEmpty {
                    Text(LoanFormConstant.noData)
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.top, 40)
                    Spacer()
                } else {
                    // saved list 
                    List {
                        ForEach(viewModel.savedForms) { form in
                            LoanListRow(form: form)
                        }
                        .onDelete(perform: viewModel.deleteForm)
                    }
                    .listStyle(PlainListStyle())
                }
                
            }
            .navigationTitle(LoanFormConstant.listTitle)
            
        }
        .onAppear {
            viewModel.loadForms()
        }
        
    }
}




struct SavedFormsListView_Previews: PreviewProvider {
    static var previews: some View {
        SavedFormsListView(viewModel: FormViewModel())
    }
}

//
//  FormViewModel.swift
//  TSBMobileInterviewTest
//
//  Created by Navaldeep Kaur on 04/10/25.
//

import SwiftUI
import Combine


class FormViewModel: ObservableObject {
    @Published var form = ApplicationForm()
    
    // Error states
    @Published var personalInfoError: String?
    @Published var financialInfoError: String?
    
    @Published var savedForms: [ApplicationForm] = []
    private let storage = FormStorage()
    
    init() {
        loadForms()
    }
    
    //MARK:- Save/load loan forms from userDefault
    
    func submitForm() {
        savedForms.append(form)
        saveForms()
        resetForm()
    }
    
    func saveForms() {
        print("Saving forms:", savedForms)
        storage.saveForms(savedForms)
    }
    
    func loadForms() {
        savedForms = storage.loadForms()
    }
    
    func deleteForm(at offsets: IndexSet) {
           savedForms.remove(atOffsets: offsets)
           saveForms()
       }
    
    func resetForm() {
        form = ApplicationForm() // assign a new empty form
    }
    
    // MARK: - Validations
    func validatePersonalInfo() -> Bool {
        //Full Name
        if form.fullName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            personalInfoError = "Full Name is required"
            return false
        }
        
        //Email
        let email = form.email.trimmingCharacters(in: .whitespacesAndNewlines)
        let emailRegex = "^[A-Z0-9._%+-]+@[A-Z0-9.-]+\\.[A-Z]{2,}$"
        let emailPredicate = NSPredicate(format: "SELF MATCHES[c] %@", emailRegex)
        if !emailPredicate.evaluate(with: email) {
            personalInfoError = "Invalid Email Address"
            return false
        }
        
        //Phone Number
        let phone = form.phone.trimmingCharacters(in: .whitespacesAndNewlines)
        if phone.isEmpty || !phone.allSatisfy(\.isNumber) {
            personalInfoError = "Invalid Phone Number"
            return false
        }
        
        //Gender
        if form.gender.isEmpty {
            personalInfoError = "Please select a Gender"
            return false
        }
        personalInfoError = nil
        return true
    }
    
    func validateFinancialInfo() -> Bool {
        guard let income = Double(form.annualIncome),
              let loan = Double(form.loanAmount) else {
            financialInfoError = "Income and Loan must be valid numbers"
            return false
        }
        
        if income <= 0 {
            financialInfoError = "Income must be greater than 0"
            return false
        }
        
        if loan <= 0 {
            financialInfoError = "Loan amount must be greater than 0"
            return false
        }
        
        if loan > income * 0.5 {
            financialInfoError = "Loan cannot exceed 50% of annual income"
            return false
        }
        
        let irdNumber = form.irdNumber.trimmingCharacters(in: .whitespacesAndNewlines)
        if irdNumber.isEmpty || !irdNumber.allSatisfy(\.isNumber) {
            financialInfoError = "IRD Number must be valid numbers"
            return false
        }
        
        financialInfoError = nil
        return true
    }
    
}

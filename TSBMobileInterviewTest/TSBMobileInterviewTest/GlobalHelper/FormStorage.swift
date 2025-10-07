//
//  FormStorage.swift
//  TSBMobileInterviewTest
//
//  Created by Navaldeep Kaur on 06/10/25.
//

import Foundation

class FormStorage {
    private let key = "savedLoanForms"
    
    func saveForms(_ forms: [ApplicationForm]) {
        if let encoded = try? JSONEncoder().encode(forms) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    
    func loadForms() -> [ApplicationForm] {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([ApplicationForm].self, from: data) {
            return decoded
        }
        return []
    }
}

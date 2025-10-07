//
//  TSBMobileInterviewTestApp.swift
//  TSBMobileInterviewTest
//
//  Created by Navaldeep Kaur on 04/10/25.
//

import SwiftUI

@main
struct TSBMobileInterviewTestApp: App {
    @StateObject var formViewModel = FormViewModel()
    
    var body: some Scene {
        WindowGroup {
            SavedFormsListView(viewModel: formViewModel)
        }
    }
}

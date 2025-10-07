//
//  StepIndicatorView.swift
//  TSBMobileInterviewTest
//
//  Created by Navaldeep Kaur on 04/10/25.
//

import SwiftUI

struct StepIndicatorView: View {
    let currentStep: Int
    let totalSteps: Int
    
    var body: some View {
        HStack {
            ForEach(1...totalSteps, id: \.self) { step in
                Circle()
                    .fill(step <= currentStep ? Color.green : Color.gray.opacity(0.3))
                    .frame(width: 20, height: 20)
                    .overlay(Text("\(step)").foregroundColor(.white).font(.caption))
                
                if step != totalSteps {
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(height: 2)
                        .padding(.horizontal, 4)
                }
            }
        }
        .padding()
    }
}


struct StepIndicatorView_Previews: PreviewProvider {
    static var previews: some View {
        StepIndicatorView(currentStep: 1, totalSteps: 3)
    }
}

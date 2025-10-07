//
//  SuccessView.swift
//  TSBMobileInterviewTest
//
//  Created by Navaldeep Kaur on 07/10/25.
//

import SwiftUI

struct SuccessView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 40))
                .foregroundColor(.green)
            
            Text(LoanFormConstant.submitted)
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.green)
        }
        .frame(width: 250, height: 200)
        .background(Color.white)
        .cornerRadius(20)
        .shadow(radius: 10)
    }
}

struct SuccessView_Previews: PreviewProvider {
    static var previews: some View {
        SuccessView()
    }
}

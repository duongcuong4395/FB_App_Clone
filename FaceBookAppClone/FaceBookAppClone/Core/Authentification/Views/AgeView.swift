//
//  AgeView.swift
//  FaceBookAppClone
//
//  Created by Macbook on 7/3/25.
//

import SwiftUI

struct AgeView: View {
    @Environment(\.dismiss) private var dismiss
    
    @ObservedObject private var registrationVM: RegistrationViewModel
    
    init(registrationVM: RegistrationViewModel) {
        self._registrationVM = ObservedObject(wrappedValue: registrationVM)
    }
    
    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            VStack(alignment: .leading, spacing: 20) {
                Text("How old are you?")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding(.top)
                
                TextField("Age", text: $registrationVM.age)
                    .customTextFieldViewModifier(width: size.width + 5)
                VStack {
                    NavigationLink {
                        GenderView(registrationVM: registrationVM)
                            .navigationBarBackButtonHidden()
                    } label: {
                        Text("Next")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .frame(width: proxy.size.width - 25, height: 44)
                            .background(.blue)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 30))
                            
                    }
                    Text("Use date of birth")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .frame(width: proxy.size.width - 25, height: 44)
                        .background(.white)
                        .foregroundStyle(Color(.darkGray))
                        .clipShape(RoundedRectangle(cornerRadius: 30))
                }
                
                
                Spacer()
                HStack {
                    Spacer()
                    Text("Already have an account?")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundStyle(.blue)
                    Spacer()
                }
            }
            .padding()
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Image(systemName: "arrow.backward")
                        .imageScale(.large)
                        .onTapGesture {
                            dismiss()
                        }
                }
            }
            .background(Color(.systemGray5))
        }
    }
}

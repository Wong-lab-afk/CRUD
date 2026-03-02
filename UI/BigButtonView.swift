//
//  BigButtonView.swift
//  Swift_Crud_EJCLass
//
//  Created by Jesus Wong on 24/02/26.
//

import SwiftUI

struct BigButtonView: View {
    var action: () -> Void
    var text : String
    var body: some View {
        Button(action: action){
            Text(text)
                .font(.system(.body, design: .rounded))
                .foregroundColor(.white)
                .bold()
                .padding()
                .frame(minWidth: 0, maxWidth: .infinity)
                .background(LinearGradient(gradient: Gradient(colors:[
                    Color(red:251/255, green: 128/255, blue: 128/255),
                    Color(red: 253/255, green: 293/255, blue: 104/255)]),
                    startPoint: .leading, endPoint: .trailing))
                .cornerRadius(10)
                .padding(.horizontal)
                            
        }
    }
}

#Preview {
    BigButtonView(action: {}, text: "Click me")
}

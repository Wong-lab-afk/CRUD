//
//  LoginView.swift
//  Swift_Crud_EJCLass
//
//  Created by Jesus Wong on 23/02/26.
//

import SwiftUI
import Combine

struct LogInView: View {
    @Environment(\.presentationMode) var presentationMode;
    @EnvironmentObject var logInVM : LogInVM;
    var body: some View {
        VStack{
            Text("Log In")
                .font(.system(.largeTitle, design: .rounded))
                .bold()
                .padding(.bottom, 30)
            FormField(fieldName: "Usuario", fieldValue: $logInVM.usuario)
            RequirementText(text: "Debe tener almenos 4 caracteres", isStrikeThrough: logInVM.esUsuarioValido)
                .padding()
            FormField(fieldName: "Contraseña", fieldValue: $logInVM.password, isSecure: true)
            VStack{
                RequirementText(iconName:"lock.open", iconColor: Color.secondary, text: "Debe ser 8 caracteres Minimo", isStrikeThrough: logInVM.siTiene8Caracteres)
                RequirementText(iconName:"lock", iconColor: Color.secondary, text: "Debe tener alguna letra", isStrikeThrough: logInVM.siTieneMayusculas)
            }
            .padding()
            .padding(.bottom, 50)
            BigButtonView(action: {
                logInVM.Entrar()
                self.presentationMode.wrappedValue.dismiss()
            },text: "Login")
        }
    }
}
#Preview {
    LogInView()
        .LoadAppEnvironemnt()
}

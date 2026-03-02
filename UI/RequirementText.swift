//
//  RequirementText.swift
//  Swift_Crud_EJCLass
//
//  Created by Jesus Wong on 24/02/26.
//

import SwiftUI

struct RequirementText: View {
    var iconName = "xmark.square"
    var iconColor = Color(red:251/255, green: 128/255, blue: 128/255)
    var text = ""
    var isStrikeThrough = false
    var body: some View {
        HStack{
            Image(systemName: iconName)
                .foregroundColor(iconColor)
            Text(text)
                .font(.system(.body, design: .rounded))
                .foregroundColor(.secondary)
                .strikethrough(isStrikeThrough)
            Spacer()
        }
    }
}

#Preview {
    VStack(alignment: .center){
        RequirementText()
        RequirementText(text: "No tiene 8 caracteress")
        RequirementText(text: "No tiene 8 caracteress", isStrikeThrough: true)
    }
}

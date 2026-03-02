//
//  Swift_Crud_EJCLassApp.swift
//  Swift_Crud_EJCLass
//
//  Created by Jesus Wong on 19/02/26.
//

import SwiftUI

@main
struct Swift_Crud_EJCLassApp: App {
    var body: some Scene {
        WindowGroup {
            MainView()
                .LoadAppEnvironemnt()
        }
    }
}
extension View{
    func LoadAppEnvironemnt() -> some View{
        let mS = MainStore()
        let mainvm = MainViewModel(mainStore: mS)
        let loginvm = LogInVM(mainStore: mS)
        
        return self.environmentObject(mS)
            .environmentObject(mainvm)
            .environmentObject(loginvm)
    }
}

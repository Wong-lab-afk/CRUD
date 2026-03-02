//
//  MainView.swift
//  Swift_Crud_EJCLass
//
//  Created by Jesus Wong on 25/02/26.
//

import SwiftUI

struct MainView: View {
    
    @EnvironmentObject var vm:MainViewModel
    
    var body: some View {
        Text("Catalogo")
        NavigationView(){
            List{
                if vm.needLogin{
                    Text("Debes Logearte")
                    BigButtonView(action: {
                        vm.mostrarlogin = true
                    }, text: "Desea logearte")
                        
                    }
                else{
                    NavigationLink(destination:Text("Compras view")){
                        Text("Compras")
                    }
                    NavigationLink(destination:Text("Productos view")){
                        Text("Productos")
                    }
                    NavigationLink(destination:Text("Buscar view")){
                        Text("Buscar")
                    }
                    NavigationLink(destination:Text("Etc view")){
                        Text("Etc...")
                    }
                }
            }
        }
        .sheet(isPresented: $vm.mostrarlogin){
            LogInView()
        }
    }
}

#Preview {
    MainView().LoadAppEnvironemnt()
}

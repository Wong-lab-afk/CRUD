//
//  MainStore.swift
//  Swift_Crud_EJCLass
//
//  Created by Jesus Wong on 25/02/26.
//

import Foundation
import Combine

class MainStore : ObservableObject{
    @Published private(set) var usuario:String = ""
    public func loginUsuario(nuevoUsuario:String){
        if nuevoUsuario.count > 0{
            usuario = nuevoUsuario
        }
        else{
            usuario = ""
        }
    }
    public func logoutUsuario(){
        usuario = ""
    }
    public var needLogin: Bool{
        usuario.count == 0
    }
}

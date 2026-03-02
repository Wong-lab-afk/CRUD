//
//  MainViewModel.swift
//  Swift_Crud_EJCLass
//
//  Created by Jesus Wong on 25/02/26.
//

import Foundation
import Combine

class MainViewModel : ObservableObject {
    var mainStore:MainStore
    @Published public var mostrarlogin : Bool
    init(mainStore: MainStore) {
        self.mainStore = mainStore
        self.mostrarlogin = mainStore.needLogin
    }
    public var usuario:String{
        mainStore.usuario
    }
    public var needLogin:Bool{
        get{
            mainStore.needLogin
        }
    }
}

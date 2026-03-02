//
//  Loginvm.swift
//  Swift_Crud_EJCLass
//
//  Created by Jesus Wong on 23/02/26.
//
import Foundation
import Combine
class LogInVM : ObservableObject{
    var mainStore: MainStore
    
    @Published var usuario:String = ""
    @Published var password:String = ""
    
    @Published var esUsuarioValido:Bool = false
    @Published var siTiene8Caracteres:Bool = false
    @Published var siTieneMayusculas:Bool = false
    
    private var cancellableSet: Set<AnyCancellable> = []
    
    init(mainStore:MainStore){
        //Validar Usuario
        self.mainStore = mainStore
        $usuario
            .receive(on: RunLoop.main)
            .map {
                username in
                return username.count >= 4
            }
            .assign(to: \.esUsuarioValido, on: self)
            .store(in: &cancellableSet)
        
        //Validando 8 Caracteres
        $password
            .receive(on: RunLoop.main)
            .map {
                password in
                return password.count >= 8
            }
            .assign(to: \.siTiene8Caracteres, on: self)
            .store(in: &cancellableSet)
        
        //Validando Mayusculas
        $password
            .receive(on: RunLoop.main)
            .map {
                password in
                let pattern = "[A-Z]"
                if let _=password.range(of: pattern, options: .regularExpression) {
                    return true
                }else{
                    return false
                }
            }
                    .assign(to: \.siTieneMayusculas, on: self)
                    .store(in: &cancellableSet)
        }
    func esValido() -> Bool{
        return esUsuarioValido && siTieneMayusculas && siTiene8Caracteres
    }
    func Entrar(){
        if esValido(){
            self.mainStore.loginUsuario(nuevoUsuario: usuario)
        }
        else{
            //Mensaje de error
        }
        
    }
    
}

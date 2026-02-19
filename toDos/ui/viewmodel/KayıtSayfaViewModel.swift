//
//  KayıtSayfaViewModel.swift
//  toDos
//
//  Created by Ege Yalki on 19.02.2026.
//

import Foundation

class KayıtSayfaViewModel {
    var krepo = YazilanlarDaoRepository()
    func kaydet(name:String){
        krepo.kaydet(name: name)
    }
    
}

//
//  DataySayfaViewModel.swift
//  toDos
//
//  Created by Ege Yalki on 19.02.2026.
//

import Foundation

class DetaySayfaViewModel {
    var krepo = YazilanlarDaoRepository()
    
    func update(name:String,id:Int){
        krepo.update(name: name, id: id)
    }
}

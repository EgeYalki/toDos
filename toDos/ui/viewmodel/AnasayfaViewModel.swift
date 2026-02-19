//
//  AnasayfaViewModel.swift
//  toDos
//
//  Created by Ege Yalki on 19.02.2026.
//

import Foundation
import RxSwift

class AnasayfaViewModel {
    var krepo = YazilanlarDaoRepository()
    var yazilanlarListesi = BehaviorSubject<[Yazilanlar]>(value: [Yazilanlar]())
    
    init(){
        veritabaniKopyala()
        yazilanlarListesi = krepo.yazilanlarListesi
        YazilanlariYukle()
    }
    
    func sil(id:Int){
        krepo.sil(id: id)
    }
    
    func ara(aramaKelimesi:String){
        krepo.ara(aramaKelimesi: aramaKelimesi)
    }
    
    func YazilanlariYukle(){
        krepo.YazilanlariYukle()
    }
    
    func veritabaniKopyala(){
            let bundleYolu = Bundle.main.path(forResource: "rehberr", ofType: ".sqlite")
            let hedefYol = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true).first!
            let kopyalanacakYer = URL(fileURLWithPath: hedefYol).appendingPathComponent("rehberr.sqlite")
            let fileManager = FileManager.default
            if fileManager.fileExists(atPath: kopyalanacakYer.path){
                print("Database already exist.")
            }else{
                do{
                    try fileManager.copyItem(atPath: bundleYolu!, toPath: kopyalanacakYer.path)
                }catch{}
            }
    }
}

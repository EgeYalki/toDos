//
//  YazilanlarDaoRepository.swift
//  toDos
//
//  Created by Ege Yalki on 19.02.2026.
//

import Foundation
import RxSwift

class YazilanlarDaoRepository {
    
    var yazilanlarListesi = BehaviorSubject<[Yazilanlar]>(value: [Yazilanlar]())
    
    let db:FMDatabase? //veri tabanına erişim nesnesi
    
    init(){
        let hedefYol = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true).first!
        let veriTabaniURL = URL(fileURLWithPath: hedefYol).appendingPathComponent("rehberr.sqlite")
        
        db = FMDatabase(path: veriTabaniURL.path) // veri tabanına erişim sağlayacak
    }
    
    
    
    func kaydet(name:String){
        db?.open()
        
        
        do{
             try db!.executeUpdate("INSERT INTO Yazilanlar (name) VALUES (?)", values: [name])
        }catch{
            print(error.localizedDescription)
        }
        
        db?.close()
    }
    
    func update(name:String,id:Int){
        db?.open()
        
        
        do{
             try db!.executeUpdate("UPDATE Yazilanlar SET name = ? WHERE id = ?", values: [name,id])
        }catch{
            print(error.localizedDescription)
        }
        
        db?.close()
    }
    
    func sil(id:Int){
        db?.open()
        
        
        do{
             try db!.executeUpdate("DELETE FROM Yazilanlar WHERE id = ?", values: [id])
            YazilanlariYukle()//hem veri tabanından sildirir hemde arayüzden
        }catch{
            print(error.localizedDescription)
        }
        
        db?.close()
        
    }
    
    func ara(aramaKelimesi:String){
        db?.open()
        var liste = [Yazilanlar]()
        
        do{
            let rs = try db!.executeQuery("SELECT * FROM Yazilanlar WHERE name like '%\(aramaKelimesi)%' " , values: nil)
            
            while rs.next(){
                let yazi = Yazilanlar(id: Int(rs.string(forColumn: "id"))!,
                                      name: rs.string(forColumn: "name")!)
                liste.append(yazi)
            }
            yazilanlarListesi.onNext(liste)//tetikleme
        }catch{
            print(error.localizedDescription)
        }
        
        db?.close()
    }
    
    func YazilanlariYukle(){
        
        
        
        db?.open()
        var liste = [Yazilanlar]()
        
        do{
            let rs = try db!.executeQuery("SELECT * FROM Yazilanlar", values: nil)
            
            while rs.next(){
                let yazi = Yazilanlar(id: Int(rs.string(forColumn: "id"))!,
                                      name: rs.string(forColumn: "name")!)
                liste.append(yazi)
            }
            yazilanlarListesi.onNext(liste)//tetikleme
        }catch{
            print(error.localizedDescription)
        }
        
        db?.close()
    }
}

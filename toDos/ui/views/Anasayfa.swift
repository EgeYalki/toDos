//
//  ViewController.swift
//  toDos
//
//  Created by Ege Yalki on 17.02.2026.
//

import UIKit
import RxSwift

class Anasayfa: UIViewController  {
    
    @IBOutlet weak var searchBar: UISearchBar!
    @IBOutlet weak var yazilanlarTableView: UITableView!
    var yazilanlarınListesi = [Yazilanlar]()
    
    var viewModel = AnasayfaViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        searchBar.delegate = self
        yazilanlarTableView.delegate = self
        yazilanlarTableView.dataSource = self
        
        
        _ = viewModel.yazilanlarListesi.subscribe(onNext:   { liste in
            self.yazilanlarınListesi = liste
            self.yazilanlarTableView.reloadData()
        })
        
    }
    override func viewDidAppear(_ animated: Bool) {
        viewModel.YazilanlariYukle()
    }

  
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toDetay"{
            if let yazi = sender as? Yazilanlar{
                let gidilecekVC = segue.destination as! Detaysayfa
                gidilecekVC.yazılan = yazi
                
            }
        }
    }
    
}

extension Anasayfa: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        viewModel.ara(aramaKelimesi: searchText)
    }
}

extension Anasayfa: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        yazilanlarınListesi.count // kaç tane veri gösterileceğini
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell { // rowlara koyulackları simgeler
        let yazi = yazilanlarınListesi[indexPath.row] // [0,1,2] kaç row varsa indeksler olarak onları doldurur,indeks olarak veriyi getirir.
        
        let hucre = tableView.dequeueReusableCell(withIdentifier: "yazilanlarHucre", for: indexPath) as! yazilanlarHucre // id ve class isimleriyle erişildi yazilanlarHucresine, ReusableCell:TableView her satır için yeni hücre üretmez.Performans için hücreleri tekrar kullanır.
        
        hucre.labelYazilan.text = yazi.name //sırayla name dekileri aktarır hucreye
        
        return hucre
        
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let yazi = yazilanlarınListesi[indexPath.row]
        performSegue(withIdentifier: "toDetay", sender: yazi)
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let silAction = UIContextualAction(style: .destructive, title: "Delete") { (action, view, bool) in
            let yazi = self.yazilanlarınListesi[indexPath.row]
            
            let alert = UIAlertController(title: "Delete Item", message: "Do you want to delete \(yazi.name!) ? ", preferredStyle: .alert)
            
            let iptalAction = UIAlertAction(title: "Cancel", style: .cancel)
            alert.addAction(iptalAction)
            
            let evetAction = UIAlertAction(title: "Yes", style: .default) { (action) in
                self.viewModel.sil(id: yazi.id!)
                
                
            }
            alert.addAction(evetAction)
            self.present(alert,animated: true)
            
        }
        return UISwipeActionsConfiguration(actions: [silAction])
    }
    
}

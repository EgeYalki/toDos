//
//  Detaysayfa.swift
//  toDos
//
//  Created by Ege Yalki on 17.02.2026.
//

import UIKit

class Detaysayfa: UIViewController {
    
    @IBOutlet weak var tfWrite: UITextField!
    
    var yazılan:Yazilanlar?
    
    var viewModel = DetaySayfaViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()

        if let y = yazılan {
            tfWrite.text = y.name
        }
    }
    

    @IBAction func buttonUpdate(_ sender: Any) {
        if let ka = tfWrite.text , let y = yazılan{
            viewModel.update(name: ka , id: y.id! )
        }
            
    }
    
  

}

//
//  KayıtSayfa.swift
//  toDos
//
//  Created by Ege Yalki on 17.02.2026.
//

import UIKit

class KayitSayfa: UIViewController {
    @IBOutlet weak var tfWrite: UITextField!
    
    var viewModel = KayıtSayfaViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        
    }
    

    @IBAction func buttonSave(_ sender: Any) {
        if let ka = tfWrite.text {
            viewModel.kaydet(name: ka)
            
        }
        
    }
    
    

}

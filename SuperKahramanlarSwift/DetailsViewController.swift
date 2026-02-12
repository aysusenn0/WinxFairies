//
//  DetailsViewController.swift
//  SuperKahramanlarSwift
//
//  Created by Aysu on 12.02.2026.
//

import UIKit

class DetailsViewController: UIViewController {

    @IBOutlet weak var textView: UILabel!
    @IBOutlet weak var imageView: UIImageView!
    var secilenWinxIsmi = ""
    var secilenWinxResmi = ""
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        imageView.image = UIImage (named: secilenWinxResmi)
        textView.text = secilenWinxResmi
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

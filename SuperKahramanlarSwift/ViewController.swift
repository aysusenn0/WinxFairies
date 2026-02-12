//
//  ViewController.swift
//  SuperKahramanlarSwift
//
//  Created by Aysu on 12.02.2026.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate,UITableViewDataSource
{
    
    @IBOutlet weak var tableView: UITableView!
    var secilenIsim: String = ""
    var secilenResim: String = ""
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        tableView.delegate = self
        tableView.dataSource = self
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int)
        -> Int
    {
        return periler.count  //kaç kere
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath)
        -> UITableViewCell
    {
        let cell = UITableViewCell()
        cell.textLabel?.text = periler[indexPath.row].name
        return cell
    }

    func tableView(
        _ tableView: UITableView,
        editingStyleForRowAt indexPath: IndexPath,
        commit editingStyle: UITableViewCell.EditingStyle
    ) {
        if editingStyle == .delete {
            periler.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        secilenIsim = periler[indexPath.row].name
        secilenResim = periler[indexPath.row].imageName
        performSegue(withIdentifier: "toDetailsVC", sender: nil)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toDetailsVC" {
            let destinationVC = segue.destination as? DetailsViewController
            destinationVC?.secilenWinxIsmi = secilenIsim
            destinationVC?.secilenWinxResmi = secilenResim
        }
    }
}

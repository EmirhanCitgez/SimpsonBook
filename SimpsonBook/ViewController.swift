//
//  ViewController.swift
//  SimpsonBook
//
//  Created by Emirhan Çitgez on 4.03.2025.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource{
    
    
    @IBOutlet weak var tableView: UITableView!
    
    var strawHat = [StrawHatCrew]()
    var chosenStrawHat : StrawHatCrew?
    

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        tableView.delegate = self
        tableView.dataSource = self
        
        let luffy = StrawHatCrew(nameInit: "MONKEY D. LUFFY", imageInit: UIImage(named: "Luffy1")!, valueInit: "$3,000,000,000")
        let zoro = StrawHatCrew(nameInit: "RORONOA ZORO", imageInit: UIImage(named: "Zoro")!, valueInit: "$1,111,000,000")
        let nami = StrawHatCrew(nameInit: "NAMI", imageInit: UIImage(named: "Nami")!, valueInit: "$366,000,000")
        let usopp = StrawHatCrew(nameInit: "GOD USOPP", imageInit: UIImage(named: "Usopp")!, valueInit: "$500,000,000")
        let sanji = StrawHatCrew(nameInit: "SANJİ", imageInit: UIImage(named: "Sanji")!, valueInit: "$1,032,000,000")
        let chopper = StrawHatCrew(nameInit: "CHOPPER", imageInit: UIImage(named: "Chopper")!, valueInit: "$1,000")
        let robin = StrawHatCrew(nameInit: "NICO ROBİN", imageInit: UIImage(named: "Robin")!, valueInit: "$930,000,000")
        let franky = StrawHatCrew(nameInit: "FRANKY", imageInit: UIImage(named: "Franky")!, valueInit: "$394,000,000")
        let brook = StrawHatCrew(nameInit: "SK BROOK", imageInit: UIImage(named: "Brook")!, valueInit: "$383,000,000")
        let jinbe = StrawHatCrew(nameInit: "JINBE", imageInit: UIImage(named: "Jinbe")!, valueInit: "$1,100,000,000")
        
        strawHat.append(luffy)
        strawHat.append(zoro)
        strawHat.append(nami)
        strawHat.append(usopp)
        strawHat.append(sanji)
        strawHat.append(chopper)
        strawHat.append(robin)
        strawHat.append(franky)
        strawHat.append(brook)
        strawHat.append(jinbe)
        
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return strawHat.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        var content = cell.defaultContentConfiguration()
        content.text = strawHat[indexPath.row].name
        cell.contentConfiguration = content
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        chosenStrawHat = strawHat[indexPath.row]
        self.performSegue(withIdentifier: "toDetailsVC", sender: nil)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toDetailsVC" {
            let destinationVC = segue.destination as! DetailsVC
            destinationVC.selectedStrawHat = chosenStrawHat
        }
    }

}


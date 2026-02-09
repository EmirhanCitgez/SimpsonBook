//
//  DetailsVC.swift
//  SimpsonBook
//
//  Created by Emirhan Çitgez on 4.03.2025.
//

import UIKit

class DetailsVC: UIViewController {
    
    @IBOutlet weak var wantedLabel: UILabel!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var deadOrAliveLabel: UILabel!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var valueLabel: UILabel!
    @IBOutlet weak var ınformationButton: UIBarButtonItem!
    
    var selectedStrawHat: StrawHatCrew?
    let textColor = UIColor(red: 51/255, green: 51/255, blue: 51/255, alpha: 1.0)
    
    

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
        nameLabel.text = selectedStrawHat?.name
        imageView.image = selectedStrawHat?.image
        valueLabel.text = selectedStrawHat?.value
        
        let backgroundImage = UIImageView(frame: UIScreen.main.bounds)
        backgroundImage.image = UIImage(named: "oldpaper")
        backgroundImage.alpha = 0.80
        backgroundImage.contentMode = .scaleAspectFill
        self.view.insertSubview(backgroundImage, at: 0)
        
        wantedLabel.font = UIFont(name: "Cowboy Movie", size: 85)
        wantedLabel.textColor = UIColor.black
        wantedLabel.layer.shadowOpacity = 0.7
        wantedLabel.layer.shadowOffset = CGSize(width: 1, height: 3)
        
        imageView.alpha = 0.8 // Hafif solukluk ekler
        imageView.layer.borderColor = UIColor.brown.cgColor
        imageView.layer.borderWidth = 4
        imageView.layer.cornerRadius = 4
        imageView.layer.masksToBounds = true
        
        deadOrAliveLabel.font = UIFont(name: "Cowboy Movie", size: 37)
        deadOrAliveLabel.textColor = textColor
        deadOrAliveLabel.layer.shadowOpacity = 0.6
        deadOrAliveLabel.layer.shadowOffset = CGSize(width: 1, height: 2)
        
        nameLabel.font = UIFont(name: "Cowboy Movie", size: 50)
        nameLabel.textColor = textColor
        nameLabel.layer.shadowOpacity = 0.5
        nameLabel.layer.shadowOffset = CGSize(width: 1, height: 2)
        
        valueLabel.font = UIFont(name: "Cowboy Movie", size: 55)
        valueLabel.textColor = textColor
        valueLabel.layer.shadowOpacity = 0.6
        valueLabel.layer.shadowOffset = CGSize(width: 1, height: 2)
        
        
    }
    

}

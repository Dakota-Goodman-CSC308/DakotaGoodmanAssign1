//
//  ViewController.swift
//  DakotaGoodmanAssign1
//
//  Created by Goodman, Dakota K. on 2/3/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var MainScreenHeading: UILabel!
    @IBOutlet weak var InputTextField: UITextField!
    @IBOutlet weak var UnitsButton: UIButton!
    @IBOutlet weak var OutputLabel: UILabel!
    @IBOutlet weak var ConvertButton: UIButton!
    
    @IBAction func unitButton(sender:Any){
        let actionSheet = UIAlertController(title:nil, message:nil, preferredStyle: .alert)
        let degreesF = UIAlertAction(title: "Fahrenheit", style: .default){(action)in self.UnitsButton.setTitle("Fahrenheit", for:.normal)}
        let degreesC = UIAlertAction(title: "Celsius", style: .default){(action)in self.UnitsButton.setTitle("Celsius", for:.normal)}
        let milesHr = UIAlertAction(title: "Miles/Hr", style: .default){(action)in self.UnitsButton.setTitle("Miles/Hr", for:.normal)}
        let kmHr = UIAlertAction(title: "Km/Hr", style: .default){(action)in self.UnitsButton.setTitle("Km/Hr", for:.normal)}
        actionSheet.addAction(degreesF)
        actionSheet.addAction(degreesC)
        actionSheet.addAction(milesHr)
        actionSheet.addAction(kmHr)
        self.present(actionSheet, animated:true, completion:nil)
    }
    
    @IBAction func convertButton(sender:Any){
        let units = UnitsButton.titleLabel?.text ?? ""
        let value = Double(InputTextField.text ?? "0") ?? 0
        switch units{
        case "Celsius":
            let conversion = (value * (9/5) + 32)
            OutputLabel.text = String(format: "%.1f °F", conversion)
            break
        case "Fahrenheit":
            let conversion = (value - 32) * (5/9)
            OutputLabel.text = String(format: "%.1f °C", conversion)
            break
        case "Miles/Hr":
            let conversion = (value/0.621371)
            OutputLabel.text = String(format: "%.6f Km/Hr", conversion)
            break
        case "Km/Hr":
            let conversion = (value*0.621371)
            OutputLabel.text = String(format: "%.6f Miles/Hr", conversion)
            break
        default:
            break
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

//
//  DistanceViewController.swift
//  Converter
//
//  Created by Joel McGillivray on 2023-10-12.
//

import UIKit

class DistanceViewController: UIViewController, UITextFieldDelegate {
    
    
    /// The distance label
    @IBOutlet var distanceLabel: UILabel!
    
    /// The distance text field
    @IBOutlet var textField: UITextField!
    
    /// This formats the correct decimal placement and decimal places
    let numberFormatter: NumberFormatter = {
        let nf = NumberFormatter()
        nf.numberStyle = .decimal
        nf.minimumFractionDigits = 0
        nf.maximumFractionDigits = 1
        return nf
    }()
    
    
    /// This is the loading of the parent view before this view
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    /// Determines whether changes to a text field should be allowed, prevents multiple decimal separators
    /// - Parameters:
    ///   - textField: the text field that is being edited
    ///   - range: the range of characters being replaced
    ///   - string: the replacement string being entered
    /// - Returns: true if change should be allowed, otherwise false.
    func textField(_ textField: UITextField,
                   shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {
        let existingTextHasDecimalSeparator = textField.text?.range(of: ".")
            let replacementTextHasDecimalSeparator = string.range(of: ".")
            
            if existingTextHasDecimalSeparator == nil || replacementTextHasDecimalSeparator == nil {
                return true
            } else {
                return false
            }
    }

    
    /// The action method that will convert kilometers to miles, if the values are anything but doubles than it states unable to convert, plus the entry. If it is empty then it returns '???'
    @IBAction func kilToMiles() {
        if let inputText = textField.text, !inputText.isEmpty {
            if let inputDouble = Double(inputText) {
                let inputMeasurement = Measurement(value: inputDouble, unit: UnitLength.kilometers)
                let milesValue = inputMeasurement.converted(to: UnitLength.miles).value
                
                let resultText = "\(numberFormatter.string(from: NSNumber(value: inputDouble))!) Kilometer(s) is \(numberFormatter.string(from: NSNumber(value: milesValue))!) Miles"
                distanceLabel.text = resultText
            } else {
                distanceLabel.text = "Unable to convert \(inputText)"
            }
        } else {
            distanceLabel.text = "???"
        }
    }
    
    
    /// The action method that will convert miles to kilometers, if the values are anything but doubles than it states unable to convert, plus the entry. If it is empty then it returns '???'
    @IBAction func milesToKil() {
        if let inputText = textField.text, !inputText.isEmpty {
            if let inputDouble = Double(inputText) {
                let inputMeasurement = Measurement(value: inputDouble, unit: UnitLength.kilometers)
                let kiloValue = inputMeasurement.converted(to: UnitLength.miles).value
                
                let resultText = "\(numberFormatter.string(from: NSNumber(value: inputDouble))!) Mile(s) is \(numberFormatter.string(from: NSNumber(value: kiloValue))!) Kilometres"
                distanceLabel.text = resultText
            } else {
                distanceLabel.text = "Unable to convert \(inputText)"
            }
        } else {
            distanceLabel.text = "???"
        }
    }
    
    /// Dismisses the keyboard when tapping outside the text field
    /// - Parameter sender: The UITapGestureRecognizer that triggered the action.
    @IBAction func dismissKeyboard(_ sender: UITapGestureRecognizer) {
        textField.resignFirstResponder()
    }

}

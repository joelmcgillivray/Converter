//
//  ViewController.swift
//  Converter
//  I, Joel McGillivray, student number 000200660, certify that this material is my original work. No other person's work has been used without due acknowledgement and I have not made my work available to anyone else.
//
//  Created by Joel McGillivray on 2023-10-12.
//

import UIKit

class TemperatureViewController: UIViewController, UITextFieldDelegate {

    
    /// This is for the temperature label
    @IBOutlet var tempLabel: UILabel!
    
    /// This is for the temperature text field
    @IBOutlet var tempTextField: UITextField!
    
    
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
    
    
    /// This action method converts the celsius to fahrenheit, if the values are anything but doubles than it states unable to convert, plus the entry. If it is empty then it returns '???'
    @IBAction func celsiusToF() {
        if let inputText = tempTextField.text, !inputText.isEmpty {
            if let inputDouble = Double(inputText) {
                let inputTemp = Measurement(value: inputDouble, unit: UnitTemperature.celsius)
                let fehTemp = inputTemp.converted(to: UnitTemperature.fahrenheit).value
                
                let resultText = "\(numberFormatter.string(from: NSNumber(value: inputDouble))!)°C is \(numberFormatter.string(from: NSNumber(value: fehTemp))!)°F"
                tempLabel.text = resultText
            } else {
                tempLabel.text = "Unable to convert \(inputText)"
            }
        } else {
            tempLabel.text = "???"
        }
    }
    
    /// This action method converts the fahrenheit to celsius, if the values are anything but doubles than it states unable to convert, plus the entry. If it is empty then it returns '???'
    @IBAction func farToC() {
        if let inputText = tempTextField.text, !inputText.isEmpty {
            if let inputDouble = Double(inputText) {
                let inputTemp = Measurement(value: inputDouble, unit: UnitTemperature.fahrenheit)
                let celsiusTemp = inputTemp.converted(to: UnitTemperature.celsius).value
                
                let resultText = "\(numberFormatter.string(from: NSNumber(value: inputDouble))!)°F is \(numberFormatter.string(from: NSNumber(value: celsiusTemp))!)°C"
                    tempLabel.text = resultText
            } else {
                tempLabel.text = "Unable to convert \(inputText)"
            }
        } else {
            tempLabel.text = "???"
        }
    }
    
    
    /// Dismisses the keyboard when tapping outside the text field
    /// - Parameter sender: The UITapGestureRecognizer that triggered the action.
    @IBAction func dismissKeyboard(_ sender: UITapGestureRecognizer) {
        tempTextField.resignFirstResponder()
    }
}


//
//  CurrencyViewController.swift
//  Converter
//
//  Created by Joel McGillivray on 2023-10-12.
//

import UIKit

class CurrencyViewController: UIViewController, UITextFieldDelegate {
    
    
    /// The currency label
    @IBOutlet var currencyLabel: UILabel!
    
    /// The currency text field
    @IBOutlet var currTextField: UITextField!
    
    /// This formats the correct decimal placement and decimal places, as well as the currency symbol.
    let currencyFormatter: NumberFormatter = {
        let cf = NumberFormatter()
        cf.numberStyle = .currency
        cf.currencySymbol = "$"
        cf.minimumFractionDigits = 2
        cf.maximumFractionDigits = 2
        return cf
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
    
    
    /// The action method that converts cad currency to usd currency, if the values are anything but doubles than it states unable to convert, plus the entry. If it is empty then it returns '???'
    @IBAction func cadToUsd() {
        let conversionRate: Double = 0.7409
        if let inputText = currTextField.text, !inputText.isEmpty {
            if let inputDouble = Double(inputText) {
                let inputCurrency = inputDouble
                let usdAmount = inputCurrency * conversionRate
                            
                let resultText = "\(currencyFormatter.string(from: NSNumber(value: inputDouble))!) CAD is \(currencyFormatter.string(from: NSNumber(value: usdAmount))!) USD"
                currencyLabel.text = resultText
            } else {
                currencyLabel.text = "Unable to convert \(inputText)"
            }
        } else {
            currencyLabel.text = "???"
        }
    }
    
    
    /// The action method that converts usd currency to cad currency, if the values are anything but doubles than it states unable to convert, plus the entry. If it is empty then it returns '???'
    @IBAction func usdToCad() {
        let conversionRate: Double = 0.7409
        if let inputText = currTextField.text, !inputText.isEmpty {
            if let inputDouble = Double(inputText) {
                let inputCurrency = inputDouble
                let cadAmount = inputCurrency * conversionRate
                
                let resultText = "\(currencyFormatter.string(from: NSNumber(value: inputDouble))!) USD is \(currencyFormatter.string(from: NSNumber(value: cadAmount))!) CAD"
                currencyLabel.text = resultText
            } else {
                currencyLabel.text = "Unable to convert \(inputText)"
            }
        } else {
            currencyLabel.text = "???"
        }
    }
    
    /// Dismisses the keyboard when tapping outside the text field
    /// - Parameter sender: The UITapGestureRecognizer that triggered the action.
    @IBAction func dismissKeyboard(_ sender: UITapGestureRecognizer) {
        currTextField.resignFirstResponder()
    }


}

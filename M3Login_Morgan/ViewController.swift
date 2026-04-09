//
//  ViewController.swift
//  M3Login_Morgan
//
//  Created by Morgan, Ashley F. on 2/26/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var loginLabel: UILabel!
    @IBAction func loginButton(_ sender: Any) {
        guard let id = userField.text, !id.isEmpty else {
            showAlert(message: "Enter your ID!")
            return
        }
        guard let pw = passField.text, !pw.isEmpty else {
            showAlert(message: "Enter your password!")
            return
        }
        if id == "greyson" && pw == "1234" {
            loginLabel.text = "Login Success!"
        } else {
            loginLabel.text = "Login Failed!"
        }
    }
    
    func showAlert(message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default)
        alert.addAction(okAction)
        present(alert, animated: true, completion: nil)
    }
    
    @IBOutlet weak var loginButtonOutlet: UIButton!
    @IBOutlet weak var passField: UITextField!
    @IBOutlet weak var userField: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        userField.becomeFirstResponder()
    }


}

extension ViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case userField:
            passField.becomeFirstResponder()
            break
        case passField:
            loginButton(self)
            break
        default:
            break
        }
        print(#function, textField)
        return false
    }
    
    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        if textField == userField {
            let cnt = textField.text?.count ?? 0
            let isValidID = (6...12).contains(cnt)
            textField.layer.borderWidth = isValidID ? 0 : 2
            textField.layer.borderColor = isValidID ? nil : UIColor.red.cgColor
            textField.layer.cornerRadius = isValidID ? 0 : 8
            textField.tintColor = isValidID ? view.tintColor : .red
            return isValidID
        }
        return true
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        //print(#function, textField.text, string)
        var finalID = userField.text ?? ""
        var finalPW = passField.text ?? ""
        
        if textField == userField {
            guard let range = Range(range, in: finalID) else {
                return true
            }
            finalID = finalID.replacingCharacters(in: range, with: string)
        } else if textField == passField {
            guard let range = Range(range, in: finalPW) else {
                return true
            }
            finalPW = finalPW.replacingCharacters(in: range, with: string)
        }
        
        loginButtonOutlet.isEnabled = !finalID.isEmpty && !finalPW.isEmpty
        return true
    }
}

//
//  ViewController.swift
//  Counter
//
//  Created by Дарья Савинкина on 01.08.2025.
//

import UIKit

class ViewController: UIViewController {
    var counter: Int = 0
    
    @IBOutlet weak var counterLabel: UILabel!
    
    @IBOutlet weak var historyTextView: UITextView!
    @IBOutlet weak var minusButton: UIButton!
    @IBOutlet weak var plusButton: UIButton!
    @IBOutlet weak var counterButton: UIButton!
   
   
    @IBAction func buttonDidTap(_ sender: Any) {
            counter = 0
            counterLabel.text = "Значение счётчика: \(counter)"
        appendToHistory(message: "значение сброшено")
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        counterLabel.text = "Значение счётчика: \(counter)"
        historyTextView.text = "История изменений: "
        
    }
    @IBAction func buttonAdd(_ sender: Any) {
        counter += 1
        counterLabel.text = "Значение счётчика: \(counter)"
        appendToHistory(message: "значение изменено на +1")
       }
    
    
    @IBAction func buttonSubtracts(_ sender: Any){
        if counter > 0 {
            counter -= 1
            counterLabel.text = "Значение счётчика: \(counter)"
        appendToHistory(message: "значение изменено на -1")
                }else {
                    appendToHistory(message: "попытка уменьшить значение счётчика ниже 0")
                }
    }
    private func appendToHistory(message: String) {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            let dateString = dateFormatter.string(from: Date())
            let historyEntry = "[\(dateString)]: \(message)\n"
            historyTextView.text += historyEntry
            let range = NSRange(location: historyTextView.text.count - 1, length: 1)
            historyTextView.scrollRangeToVisible(range)
        }
    }


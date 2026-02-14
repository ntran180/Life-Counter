//
//  ViewController.swift
//  Life Counter
//
//  Created by Nam Tran on 2/13/26.
//

import UIKit


class ViewController: UIViewController {

    var player1Life = 20
    var player2Life = 20
    
    
    @IBOutlet weak var player1LifeLabel: UILabel!
    @IBOutlet weak var player2LifeLabel: UILabel!
    @IBOutlet weak var resultLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateUI()
        resultLabel.text = ""
    }
    
    @IBAction func p1Plus(_ sender: UIButton) {
            changeLife(player: 1, amount: 1)
        }

        @IBAction func p1Minus(_ sender: UIButton) {
            changeLife(player: 1, amount: -1)
        }

        @IBAction func p1Plus5(_ sender: UIButton) {
            changeLife(player: 1, amount: 5)
        }

        @IBAction func p1Minus5(_ sender: UIButton) {
            changeLife(player: 1, amount: -5)
        }
    
    @IBAction func p2Plus(_ sender: UIButton) {
           changeLife(player: 2, amount: 1)
       }

       @IBAction func p2Minus(_ sender: UIButton) {
           changeLife(player: 2, amount: -1)
       }

       @IBAction func p2Plus5(_ sender: UIButton) {
           changeLife(player: 2, amount: 5)
       }

       @IBAction func p2Minus5(_ sender: UIButton) {
           changeLife(player: 2, amount: -5)
       }
    
    func changeLife(player: Int, amount: Int) {
           if player == 1 {
               player1Life += amount
           } else {
               player2Life += amount
           }

           updateUI()
           checkLoser()
       }
    func updateUI() {
           player1LifeLabel.text = "\(player1Life)"
           player2LifeLabel.text = "\(player2Life)"
       }

    func checkLoser() {
        if player1Life <= 0 {
            resultLabel.text = "Player 1 LOSES!"
        } else if player2Life <= 0 {
            resultLabel.text = "Player 2 LOSES!"
        } else {
            resultLabel.text = ""
        }
    }
    
}


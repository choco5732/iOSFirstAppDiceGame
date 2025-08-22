//
//  ViewController.swift
//  RPSGame
//
//  Created by jyjang on 2025.08.21.
//

import UIKit

class ViewController: UIViewController {
    
    // 변수이자 속성
    @IBOutlet weak var mainLabel: UILabel!
    
    @IBOutlet weak var comImageView: UIImageView!
    @IBOutlet weak var myImageView: UIImageView!
    
    @IBOutlet weak var comLabel: UILabel!
    @IBOutlet weak var myLabel: UILabel!
    
    var comChoice: Rps = Rps(rawValue: Int.random(in: 0...2))!
    var myChoice: Rps = Rps.rock
    
    // 함수이자 메소드
    // onCretae()
    override func viewDidLoad() {
        super.viewDidLoad()
        // 1. 준비 이미지 띄우기
        comImageView.image = #imageLiteral(resourceName: "ready")
        myImageView.image = UIImage(named: "ready")
        // 2. 준비 라벨 띄우기
        comLabel.text = "준비"
        myLabel.text = "준비"

        
    }
    
    @IBAction func rpsButtonTapped(_ sender: UIButton) {
        // 가위, 바위, 보를 선택해서 그 정보를 저장해야함
        guard let title = sender.currentTitle else {
            return
        } // title이 현재 있으면 변수에 저정하고, 아니면 아무동작도 안한다.
        // kotlin의 let같은 느낌
//        print(title)
        
        switch title {
        case "가위" :
            // 가위 열거형을 만들어서 저장
            myChoice = Rps.scissors
            print("가위")
        case "바위" :
            // 바위 열거형을 만들어서 저장
            myChoice = Rps.rock
            print("바위")
        case "보" :
            // 바위 열거형을 만들어서 저장
            myChoice = Rps.paper
            print("보")
        default:
            break
        }
    }
    
    @IBAction func selectButtonTapped(_ sender: UIButton) {
        // 1. 컴퓨터가 랜덤 선택한 것을 이미지뷰에 표시
        // 2. 컴퓨터가 랜덤 선택한 것을 레이블에 표시
        comChoice = Rps(rawValue: Int.random(in: 0...2))!
        switch comChoice {
        case Rps.scissors :
            comImageView.image = #imageLiteral(resourceName: "scissors")
            comLabel.text = "가위"
            
        case Rps.rock :
            comImageView.image = #imageLiteral(resourceName: "rock")
            comLabel.text = "바위"
            
        case Rps.paper :
            comImageView.image = #imageLiteral(resourceName: "paper")
            comLabel.text = "보"
        default:
            break
        }
        
        // 3. 내가 선택한 것을 이미지뷰에 표시
        // 4. 내가 선택한 것을 레이블에 표시
        switch myChoice {
        case Rps.rock:
            myImageView.image = #imageLiteral(resourceName: "rock")
            myLabel.text = "바위"
        case Rps.paper:
            myImageView.image = #imageLiteral(resourceName: "paper")
            myLabel.text = "보"
        case Rps.scissors:
            myImageView.image = #imageLiteral(resourceName: "scissors")
            myLabel.text = "가위"
        default:
            break
        }
        // 5. 선택된 정보와 컴퓨터가 선택한 정보를 비교해 승패를 판단 후 표시
        if myChoice == Rps.scissors {
            if comChoice == Rps.rock {
                mainLabel.text = "패배"
                mainLabel.textColor = .red
            }
            if comChoice == Rps.paper {
                mainLabel.text = "승리"
                mainLabel.textColor = .link
            }
            if comChoice == Rps.scissors {
                mainLabel.text = "무승부"
                mainLabel.textColor = .black
            }
        } else if myChoice == Rps.rock {
            if comChoice == Rps.rock {
                mainLabel.text = "무승부"
                mainLabel.textColor = .black
            }
            if comChoice == Rps.paper {
                mainLabel.text = "패배"
                mainLabel.textColor = .red
            }
            if comChoice == Rps.scissors {
                mainLabel.text = "승리"
                mainLabel.textColor = .link
            }
        } else { // 나 : 보
            if comChoice == Rps.rock {
                mainLabel.text = "승리"
                mainLabel.textColor = .link
            }
            if comChoice == Rps.paper {
                mainLabel.text = "무승부"
                mainLabel.textColor = .black
            }
            if comChoice == Rps.scissors {
                mainLabel.text = "패배"
                mainLabel.textColor = .red
            }
        }
    }
    
    @IBAction func resetButtonTapped(_ sender: UIButton) {
        // 1. 컴퓨터가 다시 준비 상태 이미지뷰에 표시
        comImageView.image = #imageLiteral(resourceName: "ready")
    
        // 2. 컴퓨터가 다시 준비 레이블에 표시
        comLabel.text = "준비"
        comLabel.textColor = .black
        
        // 3. 내가 선택한 것도 준비상태 이미지뷰에 표시
        myImageView.image = #imageLiteral(resourceName: "ready")
        
        // 4. 내가 선택한 것을 준비 레이블에 표시
        myLabel.text = "준비"
        myLabel.textColor = .black
        
        // 5. 메인레이블 선택하세요로 표시
        mainLabel.text = "선택하세요"
        mainLabel.textColor = .black
        
        // 6. 컴퓨터가 다시 랜덤 가위, 바위, 보를 선택 및 저장하도록 변경
        comChoice = Rps(rawValue: Int.random(in: 0...2))!
    }
}

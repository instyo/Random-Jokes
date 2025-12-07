//
//  ViewController.swift
//  Random Jokes
//
//  Created by ikhwan on 07/12/25.
//

import UIKit

class JokeViewController: UIViewController {
    private var generateJokeButtonView = JokeView()
    private var textLabel = UILabel()
    private let service: JokeServiceProtocol = JokeService()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        view.backgroundColor = .systemGroupedBackground
        view.addSubview(generateJokeButtonView)
        generateJokeButtonView.layer.shadowColor = UIColor.black.cgColor
        generateJokeButtonView.layer.cornerRadius = 16
        generateJokeButtonView.translatesAutoresizingMaskIntoConstraints = false
        generateJokeButtonView.widthAnchor.constraint(equalToConstant: 300).isActive = true
        generateJokeButtonView.heightAnchor.constraint(equalToConstant: 200).isActive = true
        generateJokeButtonView.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        generateJokeButtonView.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        
        generateJokeButtonView.delegate = self
        
        view.addSubview(textLabel)
        textLabel.text = ""
        textLabel.numberOfLines = 0
        textLabel.translatesAutoresizingMaskIntoConstraints = false
        textLabel.topAnchor.constraint(equalTo: generateJokeButtonView.bottomAnchor, constant: 16).isActive = true
        textLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        textLabel.widthAnchor.constraint(equalTo: view.widthAnchor, constant: -32).isActive = true
        
        loadJoke()
    }

    private func loadJoke() {
        Task {
            textLabel.text = "Loading.."
            
            do {
                let joke = try await service.fetchRandomJoke()
                textLabel.text = joke.joke
            } catch {
                textLabel.text = error.localizedDescription
            }
        }
    }
}

extension JokeViewController: JokeViewDelegate {
    func onTapGenerateJoke() {
        loadJoke()
        print("DEBUG : onTapGenerateJoke tapped")
    }
    
    
}

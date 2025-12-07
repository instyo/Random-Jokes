//
//  JokeView.swift
//  Random Jokes
//
//  Created by ikhwan on 07/12/25.
//

import UIKit

protocol JokeViewDelegate: AnyObject {
    func onTapGenerateJoke()
}

class JokeView: UIView {
    weak var delegate: JokeViewDelegate?
    
    private var generateJokeButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Generate Joke", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 14)
        button.setTitleColor(.white, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 12
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        backgroundColor = .systemBackground
        
        addSubview(generateJokeButton)
        generateJokeButton.addTarget(self, action: #selector(handleJokeButton), for: .touchUpInside)
        generateJokeButton.widthAnchor.constraint(equalToConstant: 200).isActive = true
        generateJokeButton.heightAnchor.constraint(equalToConstant: 44).isActive = true
        generateJokeButton.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        generateJokeButton.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    @objc func handleJokeButton() {
        print("DEBUG : handleJokeButton tapped")
        delegate?.onTapGenerateJoke()
    }
}

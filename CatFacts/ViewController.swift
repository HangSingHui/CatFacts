//
//  ViewController.swift
//  CatFacts
//
//  Created by Sing Hui Hang on 16/10/25.
//

import Playgrounds

import UIKit

class ViewController: UIViewController{
    
    let stack = UIStackView()
    let factApiURL = "https://catfact.ninja/fact"
    let photoApiURL = "https://cataas.com/cat"
    
    let photo = UIImageView()
    let factLabel = UILabel()
    let photoButton = UIButton()
    let factButton = UIButton()
    
    let activityIndicator = ActivityIndicatorController(style: .large)
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        view.backgroundColor = .orange
        setupUI()
        setupLayout()
    }

    
    private func setupUI(){
        view.addSubview(stack)
        stack.axis = .vertical
        stack.spacing = 20
        stack.alignment = .center
        stack.distribution = .equalSpacing
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        stack.addArrangedSubview(photo)
        stack.addArrangedSubview(factLabel)
        stack.addArrangedSubview(photoButton)
        stack.addArrangedSubview(factButton)
        
        //Make factLabel and photoLabel hidden first
        photo.isHidden = true
        factLabel.isHidden = true
        
        //Configure photoButton
        photoButton.setTitle("Get Free Cat", for: .normal)
        photoButton.backgroundColor = .blue
        photoButton.layer.cornerRadius = 8
        photoButton.setTitleColor(.white, for: .normal)
        photoButton.addTarget(self, action: #selector(photoButtonTapped), for: .touchUpInside)
        photoButton.translatesAutoresizingMaskIntoConstraints = false
        
        //Configure factButton
        factButton.setTitle("Get Fun Fact",for: .normal)
        factButton.backgroundColor = .green
        factButton.layer.cornerRadius = 8
        factButton.setTitleColor(.black, for: .normal)
        factButton.addTarget(self, action: #selector(factButtonTapped), for: .touchUpInside)
        factButton.translatesAutoresizingMaskIntoConstraints = false
        
        //Configure factLabel
        factLabel.numberOfLines = 0
        factLabel.textAlignment = .center
        factLabel.translatesAutoresizingMaskIntoConstraints = false
        
        //Setup activity indicator
        view.addSubview(activityIndicator)
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
    }
    
  
    
    @objc func photoButtonTapped(){
        //Call the api
        let url = URL(string: photoApiURL)!
        activityIndicator.startAnimatingIndicator()
        
        Task{
            let (data, _) = try await URLSession.shared.data(from: url)
            DispatchQueue.main.async { [weak self] in
                guard let self = self else { return }
                self.photo.image = UIImage(data: data)
                self.photo.isHidden = false
                self.activityIndicator.stopAnimatingIndicator() 
            }
            
        }
        
    }
    
    @objc func factButtonTapped(){
        //call the api
        let url = URL(string: factApiURL)!
        activityIndicator.startAnimatingIndicator()
        
        Task {
            let (data, _) = try await URLSession.shared.data(from: url)
            let catFact = try JSONDecoder().decode(CatFact.self, from: data)
            
            DispatchQueue.main.async { [weak self] in
                guard let self else { return }
                self.factLabel.text = catFact.fact
                self.factLabel.isHidden = false
                self.activityIndicator.stopAnimatingIndicator()
            }
            
            //Update factLabel
//            factLabel.text = catFact.fact
//            factLabel.isHidden  = false
        }
    }
    
    
    private func setupLayout(){
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant:20),
            stack.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant:-20),
            photo.widthAnchor.constraint(equalToConstant: 200),
            photo.heightAnchor.constraint(equalToConstant: 200),
            
            photoButton.widthAnchor.constraint(equalToConstant: 150),
            photoButton.heightAnchor.constraint(equalToConstant: 50),
            
            factButton.widthAnchor.constraint(equalToConstant: 150),
            factButton.heightAnchor.constraint(equalToConstant: 50),
            
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor)
            
            
        ])
        
    }
    


}



//#Playground("test"){
//    //Need to decode, get the commas out etc
//    struct CatFact: Codable{
//        var fact: String
//        var length: Int
//    }
//    
//    let apiURL = "https://catfact.ninja/fact"
//    let url = URL(string: apiURL)!
//    
//    Task{
//        //try - catchable, await - async
//        let (data, _) = try await URLSession.shared.data(from: url)
//        print(String(data:data, encoding:.utf8))
//        
//        //Can decode data with the cat fact
//        let catFact = try JSONDecoder().decode(CatFact.self, from: data)
//        //CatFact.self - declares the type
//        
//        print(catFact)
//    }
//    
//    
//}

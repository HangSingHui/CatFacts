//
//  ActivityIndicatorController.swift
//  CatFacts
//
//  Created by Sing Hui Hang on 16/10/25.
//

import UIKit

class ActivityIndicatorController: UIActivityIndicatorView{
    
    override init(style: UIActivityIndicatorView.Style){
        super.init(style: style)
        commonInit()
    }
    
    required init(coder: NSCoder){
        super.init(coder: coder)
        commonInit()
    }
    
    private func commonInit() {
        // Customize appearance
        color = .red             // Change the color
        hidesWhenStopped = true     // Automatically hide when not animating
        translatesAutoresizingMaskIntoConstraints = false
    }
    
    func startAnimatingIndicator(){
        startAnimating()
        isHidden = false
    }
    
    func stopAnimatingIndicator(){
        stopAnimating()
        isHidden = true
    }

    
}


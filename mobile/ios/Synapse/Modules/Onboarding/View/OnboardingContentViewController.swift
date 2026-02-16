//
//  OnboardingContentViewController.swift
//  Synapse
//
//  Created by Mohamed Sadok  Krichen on 16/9/2022.
//

import UIKit

class OnboardingContentViewController: UIViewController {

    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel! {
        didSet {
            descriptionLabel.numberOfLines = 0
            descriptionLabel.sizeToFit()
        }
    }
    
    var index = 0
    var heading = ""
    var subHeading = ""
    var image = UIImage()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        imageView.image = image
        setupTitleAndLabel(for: index)
    }
    
    func setupTitleAndLabel(for page: Int) {
        switch page {
        case 0 : setupFirstPageTitleAndDescription()
        case 1 : setupSecondPageTitleAndDescription()
        default : setupThirdPageTitleAndDescription()
        }
    }
    
    func setupFirstPageTitleAndDescription() {
        // Title
        let mutableAttributedString = NSMutableAttributedString()
        let myString1 = StringsLinker.OnboardingView.onboardingRecognition
        let myAttribute1 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Geoma Regular Demo", size: 30.0)!]
        let myAttrString1 = NSAttributedString(string: myString1, attributes: myAttribute1)
        let myString2 = StringsLinker.OnboardingView.onboardingTitle1
        let myAttribute2 = [ NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "Geoma Regular Demo", size: 30.0)!]
        let myAttrString2 = NSAttributedString(string: myString2, attributes: myAttribute2)

        mutableAttributedString.append(myAttrString1)
        mutableAttributedString.append(myAttrString2)
        titleLabel.attributedText = mutableAttributedString
        
        // description
        let mutableAttributedString1 = NSMutableAttributedString()
   
        let myString3 = StringsLinker.OnboardingView.onboardingdescription1
        let myAttribute3 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString3 = NSAttributedString(string: myString3, attributes: myAttribute3)

        let myString4 = StringsLinker.OnboardingView.onboardingdescription2
        let myAttribute4 = [ NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString4 = NSAttributedString(string: myString4, attributes: myAttribute4)

        let myString5 = StringsLinker.OnboardingView.onboardingdescription3
        let myAttribute5 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString5 = NSAttributedString(string: myString5, attributes: myAttribute5)

        let myString6 = StringsLinker.OnboardingView.onboardingdescription4
        let myAttribute6 = [ NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString6 = NSAttributedString(string: myString6, attributes: myAttribute6)

        let myString7 = StringsLinker.OnboardingView.onboardingdescription5
        let myAttribute7 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString7 = NSAttributedString(string: myString7, attributes: myAttribute7)

        let myString8 = StringsLinker.OnboardingView.onboardingdescription6
        let myAttribute8 = [ NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString8 = NSAttributedString(string: myString8, attributes: myAttribute8)

        let myString9 = StringsLinker.OnboardingView.onboardingdescription7
        let myAttribute9 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString9 = NSAttributedString(string: myString9, attributes: myAttribute9)

        let myString10 = StringsLinker.OnboardingView.onboardingdescription8
        let myAttribute10 = [ NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString10 = NSAttributedString(string: myString10, attributes: myAttribute10)

        mutableAttributedString1.append(myAttrString3)
        mutableAttributedString1.append(myAttrString4)
        mutableAttributedString1.append(myAttrString5)
        mutableAttributedString1.append(myAttrString6)
        mutableAttributedString1.append(myAttrString7)
        mutableAttributedString1.append(myAttrString8)
        mutableAttributedString1.append(myAttrString9)
        mutableAttributedString1.append(myAttrString10)

        // *** Create instance of `NSMutableParagraphStyle`
        let paragraphStyle = NSMutableParagraphStyle()

        // *** set LineSpacing property in points ***
        paragraphStyle.lineSpacing = 5.6 // Whatever line spacing you want in points

        // *** Apply attribute to string ***
        mutableAttributedString1.addAttribute(NSAttributedString.Key.paragraphStyle, value:paragraphStyle, range:NSMakeRange(0, mutableAttributedString1.length))

        descriptionLabel.attributedText = mutableAttributedString1
        descriptionLabel.sizeToFit()
    }
    func setupSecondPageTitleAndDescription() {
        // title
        let mutableAttributedString = NSMutableAttributedString()
        let myString1 = StringsLinker.OnboardingView.onboardingTitle21
        let myAttribute1 = [ NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "Geoma Regular Demo", size: 30.0)!]
        let myAttrString1 = NSAttributedString(string: myString1, attributes: myAttribute1)
        let myString2 = StringsLinker.OnboardingView.onboardingTitle22
        let myAttribute2 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Geoma Regular Demo", size: 30.0)!]
        let myAttrString2 = NSAttributedString(string: myString2, attributes: myAttribute2)

        mutableAttributedString.append(myAttrString1)
        mutableAttributedString.append(myAttrString2)
        titleLabel.attributedText = mutableAttributedString
        
        
        //description
        let mutableAttributedString1 = NSMutableAttributedString()
   
        let myString3 = StringsLinker.OnboardingView.onboardingdescription21
        let myAttribute3 = [ NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString3 = NSAttributedString(string: myString3, attributes: myAttribute3)

        let myString4 = StringsLinker.OnboardingView.onboardingdescription22
        let myAttribute4 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString4 = NSAttributedString(string: myString4, attributes: myAttribute4)

        let myString5 = StringsLinker.OnboardingView.onboardingdescription23
        let myAttribute5 = [ NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString5 = NSAttributedString(string: myString5, attributes: myAttribute5)

        let myString6 = StringsLinker.OnboardingView.onboardingdescription24
        let myAttribute6 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString6 = NSAttributedString(string: myString6, attributes: myAttribute6)

        let myString7 = StringsLinker.OnboardingView.onboardingdescription25
        let myAttribute7 = [ NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString7 = NSAttributedString(string: myString7, attributes: myAttribute7)

        let myString8 = StringsLinker.OnboardingView.onboardingdescription26
        let myAttribute8 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString8 = NSAttributedString(string: myString8, attributes: myAttribute8)

   

        mutableAttributedString1.append(myAttrString3)
        mutableAttributedString1.append(myAttrString4)
        mutableAttributedString1.append(myAttrString5)
        mutableAttributedString1.append(myAttrString6)
        mutableAttributedString1.append(myAttrString7)
        mutableAttributedString1.append(myAttrString8)


        // *** Create instance of `NSMutableParagraphStyle`
        let paragraphStyle = NSMutableParagraphStyle()

        // *** set LineSpacing property in points ***
        paragraphStyle.lineSpacing = 5.6 // Whatever line spacing you want in points

        // *** Apply attribute to string ***
        mutableAttributedString1.addAttribute(NSAttributedString.Key.paragraphStyle, value:paragraphStyle, range:NSMakeRange(0, mutableAttributedString1.length))

        descriptionLabel.attributedText = mutableAttributedString1
        descriptionLabel.sizeToFit()
    }
    func setupThirdPageTitleAndDescription() {
        
        let titleString = StringsLinker.OnboardingView.onboardingTitle3
        let titleStringAttribute = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Geoma Regular Demo", size: 30.0)!]
        let titleStringAttribute2 = NSAttributedString(string: titleString, attributes: titleStringAttribute)
        titleLabel.attributedText = titleStringAttribute2
        
        // description
        let mutableAttributedString1 = NSMutableAttributedString()
  

        let myString1 = StringsLinker.OnboardingView.onboardingdescription31
        let myAttribute1 = [ NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString1 = NSAttributedString(string: myString1, attributes: myAttribute1)
        
        let myString2 = StringsLinker.OnboardingView.onboardingdescription32
        let myAttribute2 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString2 = NSAttributedString(string: myString2, attributes: myAttribute2)
   
        let myString3 = StringsLinker.OnboardingView.onboardingdescription33
        let myAttribute3 = [ NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString3 = NSAttributedString(string: myString3, attributes: myAttribute3)

        let myString4 = StringsLinker.OnboardingView.onboardingdescription34
        let myAttribute4 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString4 = NSAttributedString(string: myString4, attributes: myAttribute4)

        let myString5 = StringsLinker.OnboardingView.onboardingdescription35
        let myAttribute5 = [ NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString5 = NSAttributedString(string: myString5, attributes: myAttribute5)

        let myString6 = StringsLinker.OnboardingView.onboardingdescription36
        let myAttribute6 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString6 = NSAttributedString(string: myString6, attributes: myAttribute6)

        let myString7 = StringsLinker.OnboardingView.onboardingdescription37
        let myAttribute7 = [ NSAttributedString.Key.foregroundColor: UIColor.black, NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 16.0)!]
        let myAttrString7 = NSAttributedString(string: myString7, attributes: myAttribute7)

      
        mutableAttributedString1.append(myAttrString1)
        mutableAttributedString1.append(myAttrString2)
        mutableAttributedString1.append(myAttrString3)
        mutableAttributedString1.append(myAttrString4)
        mutableAttributedString1.append(myAttrString5)
        mutableAttributedString1.append(myAttrString6)
        mutableAttributedString1.append(myAttrString7)
  

        // *** Create instance of `NSMutableParagraphStyle`
        let paragraphStyle = NSMutableParagraphStyle()

        // *** set LineSpacing property in points ***
        paragraphStyle.lineSpacing = 5.6 // Whatever line spacing you want in points

        // *** Apply attribute to string ***
        mutableAttributedString1.addAttribute(NSAttributedString.Key.paragraphStyle, value:paragraphStyle, range:NSMakeRange(0, mutableAttributedString1.length))

        descriptionLabel.attributedText = mutableAttributedString1
        descriptionLabel.sizeToFit()
    }

}

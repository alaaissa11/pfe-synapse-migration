//
//  LanguageHelper.swift
//  Synapse
//
//  Created by macbook on 18/7/2022.
//

import Foundation
struct LanguageHelper {
    static var language: String {
        get{
            if Locale.current.languageCode == "en"{
                return "en"
            }else if Locale.current.languageCode == "fr" {
                return "fr"
            }else {
                    return "fr"
                }
            }
        }
    }

//
//  SettingsEntities.swift
//  Synapse
//
//  Created by macbook on 6/7/2022.
//

import Foundation

struct Settings : Codable{
    var endMute: String?
    var startMute: String?
    var isOn: Bool?
    var nbrHour: Int?
}

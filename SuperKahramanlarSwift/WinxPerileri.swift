//
//  WinxPerileri.swift
//  SuperKahramanlarSwift
//
//  Created by Aysu on 12.02.2026.
//

import Foundation

struct WinxPerileri : Identifiable {
    var id = UUID()
    var name : String
    var imageName : String
}

var Bloom = WinxPerileri (name: "Bloom" , imageName: "bloom")
var Flora = WinxPerileri (name: "Flora" , imageName: "flora")
var Stella = WinxPerileri (name: "Stella" , imageName: "stella")
var Miusa = WinxPerileri (name: "Miusa" , imageName: "miusa")

var periler = [Bloom, Flora, Stella, Miusa]

//
//  EstruturaJson.swift
//  ExemploJsonTable
//
//  Created by Usuário Convidado on 29/09/25.
//

import Foundation

struct App:Decodable{
    var feed:Feed
}

struct Feed:Decodable{
    var entry:[Entry]
}

struct Entry:Decodable{
    var category:Cat
    var name:Name
    enum CodingKeys:String,CodingKey{
        case name = "im:name"
        case category
    }
}

struct Name:Decodable{
    var label:String
}

struct Cat:Decodable{
    var attributes:Atri
}

struct Atri:Decodable{
    var label:String
}

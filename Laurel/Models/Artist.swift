//
//  ArtistDetail.swift
//  Laurel
//
//  Created by 张鸿燊 on 21/2/2024.
//

import Foundation

@Observable
class Artist: Identifiable, Hashable {
    let id = UUID()
    
    var name: String
    
    init(name: String = "") {
        self.name = name
    }
    
    static func == (lhs: Artist, rhs: Artist) -> Bool {
        return lhs.name == rhs.name
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(name)
    }
}

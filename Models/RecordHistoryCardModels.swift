//
//  RecordHistoryCardModels.swift
//  projectdetail
//
//  Created by Rendi Septrian on 03/05/26.
//

import Foundation

struct RecordHistoryCardModel: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
}

struct Song: Identifiable {
    let id = UUID()
    let imageName: String
    let title: String
    let artist: String
}

struct SampleData {
    static let songs: [Song] = [
        Song(imageName: "laufey", title: "Promises", artist: "Laufey"),
        Song(imageName: "taylor", title: "You Belong With Me", artist: "Taylor Swift")
    ]
}

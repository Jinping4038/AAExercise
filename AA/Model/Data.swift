//
//  Untitled.swift
//  AA
//
//  Created by Jin Zhang on 9/19/25.
//

struct DataModel: Codable {
    let relatedTopics: [RelatedTopic]
    let officialWebsite: String
    
    enum CodingKeys: String, CodingKey {
        case relatedTopics = "RelatedTopics"
        case officialWebsite = "OfficialWebsite"
    }
}
struct RelatedTopic: Codable {
    let firstURL: String
    let icon: IconImage
    let result: String
    let text: String
    
    enum CodingKeys: String, CodingKey {
        case firstURL = "FirstURL"
        case icon = "Icon"
        case result = "Result"
        case text = "Text"
    }
}

struct IconImage: Codable{
    let height: String
    let url: String
    let width: String
    
    enum CodingKeys: String, CodingKey {
        case height = "Height"
        case url = "URL"
        case width = "Width"
        
    }
}

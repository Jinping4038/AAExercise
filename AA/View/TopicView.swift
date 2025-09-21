//
//  TopicView.swift
//  AA
//
//  Created by Jin Zhang on 9/19/25.
//

import SwiftUI
import Foundation

struct TopicView: View {
    var topic: RelatedTopic
    var body: some View {
        VStack{
            Text(topic.text)
            Text(topic.firstURL)
            
        }
        
    }
}
#Preview {
    TopicView(topic: RelatedTopic(
        firstURL: "https://example.com",
        icon: IconImage(height: "32", url: "https://example.com/icon.png", width: "32"),
        result: "Example result",
        text: "Example text"
    ))
}

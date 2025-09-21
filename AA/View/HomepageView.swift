//
//  HomepageView.swift
//  AA
//
//  Created by Jin Zhang on 9/19/25.
//

import SwiftUI

struct HomepageView: View {
    @StateObject var resultViewModel = HomepageViewModel(apiManager: APIServiceImpl())
    @State private var searchText = ""
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("RESULTS")){
                    Text("Offical Site")
                    Text("\(resultViewModel.data.officialWebsite)")
                }
                
                Section(header: Text("RELATED TOPICS")){
                    ForEach(resultViewModel.filteredData, id: \.firstURL){ item in
                        TopicView(topic: item)
                    }
                }
            }
            
            .task {
                try? await resultViewModel.getResult()
            }
            
            .navigationTitle("Search")
            .searchable(text:$searchText, prompt: "Search Items")
            .onChange(of: searchText){
                resultViewModel.filteredResult(searchContent: searchText)
            }
        }
    }
}

#Preview {
    HomepageView()
}

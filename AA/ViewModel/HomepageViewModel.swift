//
//  HomepageViewModel.swift
//  AA
//
//  Created by Jin Zhang on 9/19/25.
//

import Foundation

class HomepageViewModel: ObservableObject {
  
    
    @Published var data: DataModel
    @Published var filteredData: [RelatedTopic] = []
    let apiManager: APIService
    
    init(apiManager: APIService) {
        self.apiManager = apiManager
        self.data = DataModel(relatedTopics: [], officialWebsite: "")
       
    }
    @MainActor
    func getResult() async throws {
        do {
            self.data = try await apiManager.fetchDataFromUrl(url: APIConstant.ResultEndPoint, modelType: DataModel.self)
            print(self.data)
            self.filteredData = self.data.relatedTopics
        } catch {
            print(error.localizedDescription)
            throw error
           
        }
       
    }
    
    func filteredResult(searchContent: String){
        if searchContent.isEmpty {
            filteredData = data.relatedTopics
            
        } else {
            filteredData = data.relatedTopics.filter{result in result.text.contains(searchContent)
                
            }
        }
    }
}
    
   

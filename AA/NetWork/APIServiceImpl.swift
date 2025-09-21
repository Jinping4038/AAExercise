//
//  APIServiceImpl.swift
//  AA
//
//  Created by Jin Zhang on 9/19/25.
//

import Foundation


class APIServiceImpl{
    let urlSession: URLSession
    init(urlSession: URLSession = URLSession.shared) {
        self.urlSession = urlSession
    }
}

extension APIServiceImpl: APIService {
    func fetchDataFromUrl<T>(url: String, modelType: T.Type) async throws -> T where T : Decodable {
        do {
            guard let apiUrl = URL(string: url) else {
                throw NetworkError.invalidUrl
            }
            
            let (data, response) = try await self.urlSession.data(from: apiUrl)
            
            guard let response = response as? HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }
            
            guard (200...299).contains(response.statusCode) else {
                throw NetworkError.invalidResponseCode
            }
            
            let receivedData =  try JSONDecoder().decode(modelType.self, from: data)
            
            return receivedData
        } catch {
            throw error
        }
        
    }
}

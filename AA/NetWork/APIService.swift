//
//  Untitled.swift
//  AA
//
//  Created by Jin Zhang on 9/19/25.
//

import Foundation

protocol APIService {
    func fetchDataFromUrl<T: Decodable>(url: String, modelType: T.Type) async throws -> T
}

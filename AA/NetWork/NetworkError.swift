//
//  NetworkError.swift
//  AA
//
//  Created by Jin Zhang on 9/19/25.
//

import Foundation
enum NetworkError: Error {
    case invalidUrl
    case invalidResponse
    case invalidResponseCode
    case noData
}


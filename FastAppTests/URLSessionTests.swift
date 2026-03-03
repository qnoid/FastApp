//
//  URLSessionTests.swift
//  FastAppTests
//
//  Created by Markos Zoulias Charatzas on 03/03/2026.
//

import Testing
import Foundation
@testable import FastApp

import Testing
import Foundation

@Suite
struct URLSessionTests {

    let session = URLSession.shared

    @Test
    func test() async throws {
        await MockURLProtocol.stub(url: "https://token.gov.uk/token", json: #"{"email":"jame.bond@gov.uk"}"#, statusCode: 200)
        let url = try #require(URL(string: "https://token.gov.uk/token"))

        let (data, response) = try await session.data(from: url)

        #expect((response as? HTTPURLResponse)?.statusCode == 200)
        #expect(data == #"{"email":"jame.bond@gov.uk"}"#.data(using: .utf8))
    }
}

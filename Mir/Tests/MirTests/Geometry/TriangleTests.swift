// TriangleTests.swift
// Mir
//
// SPDX-License-Identifier: Apache-2.0
// Copyright © 2026 Daniil Pazin. All rights reserved.
//

import Testing
@testable import Mir

/// Checks that multiplying a triangle by a vector scales its vertices.
struct TriangleTests {

    // MARK: - Scaling

    /// Checks that each vertex's x, y and z are multiplied by the x, y and z of the factor.
    @Test(arguments: [
        (0, SIMD3<Double>(x: 2.0, y: 6.0, z: 12.0)),
        (1, SIMD3<Double>(x: 8.0, y: 15.0, z: 24.0)),
        (2, SIMD3<Double>(x: 14.0, y: 24.0, z: 36.0)),
    ])
    func multiply_byVector_scalesEachCoordinate(vertex: Int, expected: SIMD3<Double>) {
        let sut = Triangle(vertices: [
            SIMD3<Double>(x: 1.0, y: 2.0, z: 3.0),
            SIMD3<Double>(x: 4.0, y: 5.0, z: 6.0),
            SIMD3<Double>(x: 7.0, y: 8.0, z: 9.0),
        ])

        let scaled = sut * SIMD3<Double>(x: 2.0, y: 3.0, z: 4.0)

        #expect(scaled.vertices[vertex] == expected)
    }
}

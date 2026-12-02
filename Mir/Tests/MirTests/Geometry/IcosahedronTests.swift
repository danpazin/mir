// IcosahedronTests.swift
// Mir
//
// SPDX-License-Identifier: Apache-2.0
// Copyright © 2026 Daniil Pazin. All rights reserved.
//

import Testing
import simd
@testable import Mir

/// Checks the icosahedron the globe starts from.
struct IcosahedronTests {

    // MARK: - Properties

    /// How far a corner's distance from the centre may be from 1 and still count as on the unit sphere, to allow for rounding.
    private let tolerance = 1.0e-12

    // MARK: - Corners

    /// Checks that every corner of every triangle is on the unit sphere.
    @Test func triangles_everyCorner_isOnUnitSphere() {
        let sut = Icosahedron()

        for i in sut.triangles.indices {
            for j in sut.triangles[i].vertices.indices {
                #expect(abs(simd_length(sut.triangles[i].vertices[j]) - 1.0) < tolerance)
            }
        }
    }
}

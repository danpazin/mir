// IcosphereTests.swift
// Mir
//
// SPDX-License-Identifier: Apache-2.0
// Copyright © 2026 Daniil Pazin. All rights reserved.
//

import Testing
import simd
@testable import Mir

/// Checks the icosphere's triangle count, where its vertices lie, and which way its triangles face.
struct IcosphereTests {

    // MARK: - Properties

    /// How far a vertex's distance from the centre may be from 1 and still count as on the unit sphere, to allow for rounding.
    private let tolerance = 1.0e-9

    // MARK: - Count

    /// Checks that each level splits every triangle into four, against counts typed in rather than computed from 20 × 4^level.
    @Test(arguments: [
        (0, 20),
        (1, 80),
        (2, 320)
    ])
    func triangles_count_isTwentyTimesFourToTheLevel(level: Int, expected: Int) {
        let sut = Icosphere(subdivisionLevel: level)

        #expect(sut.triangles.count == expected)
    }

    // MARK: - Vertices

    /// Checks that every vertex of every triangle is on the unit sphere.
    @Test(arguments: [0, 1, 2])
    func triangles_everyVertex_isOnUnitSphere(level: Int) {
        let sut = Icosphere(subdivisionLevel: level)

        for triangle in sut.triangles {
            for vertex in triangle.vertices {
                #expect(abs(length(vertex) - 1.0) < tolerance)
            }
        }
    }

    // MARK: - Facing

    /// Checks that every triangle is wound counter-clockwise as seen from outside, so back-face culling keeps the outside.
    @Test(arguments: [0, 1, 2])
    func triangles_everyTriangle_facesOutward(level: Int) {
        let sut = Icosphere(subdivisionLevel: level)

        for triangle in sut.triangles {
            let vertices = triangle.vertices
            let normal = cross(vertices[1] - vertices[0], vertices[2] - vertices[0])
            let centre = (vertices[0] + vertices[1] + vertices[2]) / 3.0
            #expect(dot(normal, centre) > 0.0)
        }
    }
}

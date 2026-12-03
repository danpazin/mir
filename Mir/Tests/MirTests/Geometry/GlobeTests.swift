// GlobeTests.swift
// Mir
//
// SPDX-License-Identifier: Apache-2.0
// Copyright © 2026 Daniil Pazin. All rights reserved.
//

import Testing
import simd
@testable import Mir

/// Checks the globe's size and shape, and which way its triangles face.
struct GlobeTests {

    // MARK: - Properties

    /// The WGS84 equatorial radius in metres, typed in from the published standard rather than taken from `Globe`.
    private let publishedEquatorialRadius = 6_378_137.0

    /// The WGS84 polar radius in metres, typed in from the published standard rather than taken from `Globe`.
    private let publishedPolarRadius = 6_356_752.314245

    /// How far an unscaled vertex's distance from the centre may be from 1 and still count as on the surface: tight enough to catch a typo in the WGS84 numbers, loose enough for rounding.
    private let tolerance = 1.0e-12

    // MARK: - Shape

    /// Checks that every vertex lies on the WGS84 ellipsoid, with the poles on the y axis.
    @Test func triangles_everyVertex_liesOnEllipsoid() {
        let sut = Globe()
        let radii = SIMD3<Double>(x: publishedEquatorialRadius, y: publishedPolarRadius, z: publishedEquatorialRadius)

        for i in sut.triangles.indices {
            for j in sut.triangles[i].vertices.indices {
                // Dividing by the radii undoes the scaling, so a vertex on the ellipsoid lands on the unit sphere.
                let unscaled = sut.triangles[i].vertices[j] / radii
                #expect(abs(simd_length(unscaled) - 1.0) < tolerance)
            }
        }
    }

    // MARK: - Facing

    /// Checks that every triangle is wound counter-clockwise as seen from outside, so back-face culling keeps the outside.
    @Test func triangles_everyTriangle_facesOutward() {
        let sut = Globe()

        for i in sut.triangles.indices {
            let vertices = sut.triangles[i].vertices
            let normal = simd_cross(vertices[1] - vertices[0], vertices[2] - vertices[0])
            let centre = (vertices[0] + vertices[1] + vertices[2]) / 3.0
            #expect(simd_dot(normal, centre) > 0.0)
        }
    }
}

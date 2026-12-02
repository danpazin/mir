// Globe.swift
// Mir
//
// SPDX-License-Identifier: Apache-2.0
// Copyright © 2026 Daniil Pazin. All rights reserved.
//

/// The globe's surface, made of the 20 triangles of an icosahedron.
struct Globe {

    // MARK: - Properties

    /// The distance from the centre to the equator, in metres, as WGS84 defines it.
    static let equatorialRadius = 6_378_137.0

    /// The fraction by which the polar radius is shorter than the equatorial radius, as WGS84 defines it.
    static let flattening = 1.0 / 298.257223563

    /// The distance from the centre to either pole, in metres.
    static let polarRadius = equatorialRadius * (1.0 - flattening)

    /// The 20 triangles of the icosahedron, scaled to the Earth's size in metres, with the poles on the y axis.
    let triangles: InlineArray<20, Triangle> = Globe.makeTriangles()

    // MARK: - Methods

    /// Makes the icosahedron on the unit sphere, then scales it by the Earth's radii.
    private static func makeTriangles() -> InlineArray<20, Triangle> {
        let radii = SIMD3<Double>(x: equatorialRadius, y: polarRadius, z: equatorialRadius)
        let icosahedron = Icosahedron()
        return InlineArray { i in icosahedron.triangles[i] * radii }
    }
}

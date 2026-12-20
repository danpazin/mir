// Globe.swift
// Mir
//
// SPDX-License-Identifier: Apache-2.0
// Copyright © 2026 Daniil Pazin. All rights reserved.
//

/// The globe's surface, made of the triangles of an icosphere.
struct Globe {

    // MARK: - Properties

    /// The distance from the centre to the equator, in metres, as WGS84 defines it.
    static let equatorialRadius = 6_378_137.0

    /// The fraction by which the polar radius is shorter than the equatorial radius, as WGS84 defines it.
    static let flattening = 1.0 / 298.257223563

    /// The distance from the centre to either pole, in metres.
    static let polarRadius = equatorialRadius * (1.0 - flattening)

    /// How many times the icosphere splits every triangle into four. Level 4 is the lowest level whose outline stays within a pixel of the ellipsoid's, seen from the starting distance on screens up to about 2,600 pixels on their shorter side.
    private static let subdivisionLevel = 4

    /// The triangles of the icosphere, scaled to the Earth's size in metres, with the poles on the y axis.
    let triangles: [Triangle] = Globe.makeTriangles()

    // MARK: - Methods

    /// Makes the icosphere on the unit sphere, then scales it by the Earth's radii.
    private static func makeTriangles() -> [Triangle] {
        let radii = SIMD3<Double>(x: equatorialRadius, y: polarRadius, z: equatorialRadius)
        let icosphere = Icosphere(subdivisionLevel: subdivisionLevel)
        return icosphere.triangles.map { triangle in triangle * radii }
    }
}

// Icosphere.swift
// Mir
//
// SPDX-License-Identifier: Apache-2.0
// Copyright © 2026 Daniil Pazin. All rights reserved.
//

import simd

/// The icosahedron with every triangle split into four, `subdivisionLevel` times over, and every vertex on the unit sphere.
struct Icosphere {

    // MARK: - Properties

    /// The deepest subdivision allowed, to catch a mistyped level: each level takes four times the memory, and level 8 is already about 120 MB of triangles.
    private static let maximumSubdivisionLevel = 8

    /// The 20 × 4^subdivisionLevel triangles, with their vertices on the unit sphere.
    let triangles: [Triangle]

    // MARK: - Initializers

    /// Creates an icosphere by splitting the icosahedron's triangles into four, `subdivisionLevel` times over.
    init(subdivisionLevel: Int) {
        precondition(
            (0...Self.maximumSubdivisionLevel).contains(subdivisionLevel),
            "The subdivision level must be between 0 and \(Self.maximumSubdivisionLevel)."
        )
        var triangles = Self.makeIcosahedronTriangles()
        for _ in 0..<subdivisionLevel {
            triangles = Self.geodesicSubdivision(of: triangles)
        }
        self.triangles = triangles
    }

    // MARK: - Starting Shape

    /// The icosahedron's 20 triangles, as the array that subdivision starts from.
    private static func makeIcosahedronTriangles() -> [Triangle] {
        var triangles: [Triangle] = []
        for triangle in Icosahedron().triangles {
            triangles.append(triangle)
        }
        return triangles
    }

    // MARK: - Subdivision

    /// Splits every triangle into four, with the new vertices pushed out onto the unit sphere.
    private static func geodesicSubdivision(of triangles: [Triangle]) -> [Triangle] {
        var smallerTriangles: [Triangle] = []
        for triangle in triangles {
            for smallerTriangle in geodesicSubdivision(of: triangle) {
                smallerTriangles.append(smallerTriangle)
            }
        }
        return smallerTriangles
    }

    /// Splits a triangle into four at the middles of its edges, pushed out onto the unit sphere, each still counter-clockwise.
    private static func geodesicSubdivision(of triangle: Triangle) -> InlineArray<4, Triangle> {
        let a = triangle.vertices[0]
        let b = triangle.vertices[1]
        let c = triangle.vertices[2]
        let ab = normalize((a + b) / 2.0)
        let bc = normalize((b + c) / 2.0)
        let ca = normalize((c + a) / 2.0)
        return [
            Triangle(vertices: [a, ab, ca]),
            Triangle(vertices: [ab, b, bc]),
            Triangle(vertices: [ca, bc, c]),
            Triangle(vertices: [ab, bc, ca])
        ]
    }
}

// Globe+Vertices.swift
// Mir
//
// SPDX-License-Identifier: Apache-2.0
// Copyright © 2026 Daniil Pazin. All rights reserved.
//

extension Globe {

    /// Makes the vertices of every triangle, three per triangle in order, in the single precision the GPU uses.
    func makeVertices() -> [SIMD3<Float>] {
        var vertices: [SIMD3<Float>] = []
        vertices.reserveCapacity(triangles.count * 3)
        for triangle in triangles {
            for vertex in triangle.vertices {
                vertices.append(SIMD3<Float>(vertex))
            }
        }
        return vertices
    }
}

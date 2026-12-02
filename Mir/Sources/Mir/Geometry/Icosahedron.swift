// Icosahedron.swift
// Mir
//
// SPDX-License-Identifier: Apache-2.0
// Copyright © 2026 Daniil Pazin. All rights reserved.
//

import simd

/// The 20-sided shape the globe starts from: 12 corners on the unit sphere and 20 triangles between them.
struct Icosahedron {
    
    // MARK: - Properties
    
    /// The 20 triangles, with their corners on the unit sphere.
    let triangles: InlineArray<20, Triangle>
    
    // MARK: - Initializers
    
    /// Creates the 20 triangles, each wound counter-clockwise as seen from outside the icosahedron.
    init() {
        let ϕ = (1.0 + sqrt(5.0)) / 2.0
        let vertices: InlineArray<12, SIMD3<Double>> = [
            simd_normalize([-1.0,    ϕ,  0.0]), simd_normalize([ 1.0,    ϕ,  0.0]), simd_normalize([-1.0,   -ϕ,  0.0]), simd_normalize([ 1.0,   -ϕ,  0.0]),
            simd_normalize([ 0.0, -1.0,    ϕ]), simd_normalize([ 0.0,  1.0,    ϕ]), simd_normalize([ 0.0, -1.0,   -ϕ]), simd_normalize([ 0.0,  1.0,   -ϕ]),
            simd_normalize([   ϕ,  0.0, -1.0]), simd_normalize([   ϕ,  0.0,  1.0]), simd_normalize([  -ϕ,  0.0, -1.0]), simd_normalize([  -ϕ,  0.0,  1.0])
        ]
        triangles = [
            Triangle(vertices: [vertices[0], vertices[11], vertices[5]]),
            Triangle(vertices: [vertices[0], vertices[5], vertices[1]]),
            Triangle(vertices: [vertices[0], vertices[1], vertices[7]]),
            Triangle(vertices: [vertices[0], vertices[7], vertices[10]]),
            Triangle(vertices: [vertices[0], vertices[10], vertices[11]]),
            Triangle(vertices: [vertices[1], vertices[5], vertices[9]]),
            Triangle(vertices: [vertices[5], vertices[11], vertices[4]]),
            Triangle(vertices: [vertices[11], vertices[10], vertices[2]]),
            Triangle(vertices: [vertices[10], vertices[7], vertices[6]]),
            Triangle(vertices: [vertices[7], vertices[1], vertices[8]]),
            Triangle(vertices: [vertices[3], vertices[9], vertices[4]]),
            Triangle(vertices: [vertices[3], vertices[4], vertices[2]]),
            Triangle(vertices: [vertices[3], vertices[2], vertices[6]]),
            Triangle(vertices: [vertices[3], vertices[6], vertices[8]]),
            Triangle(vertices: [vertices[3], vertices[8], vertices[9]]),
            Triangle(vertices: [vertices[4], vertices[9], vertices[5]]),
            Triangle(vertices: [vertices[2], vertices[4], vertices[11]]),
            Triangle(vertices: [vertices[6], vertices[2], vertices[10]]),
            Triangle(vertices: [vertices[8], vertices[6], vertices[7]]),
            Triangle(vertices: [vertices[9], vertices[8], vertices[1]])
        ]
    }
}

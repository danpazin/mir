// Triangle.swift
// Mir
//
// SPDX-License-Identifier: Apache-2.0
// Copyright © 2026 Daniil Pazin. All rights reserved.
//

import simd

/// A flat triangle, given by its three corners.
struct Triangle {

    // MARK: - Properties

    /// The three corner positions.
    let vertices: InlineArray<3, SIMD3<Double>>

    // MARK: - Operators

    /// The same triangle, with each corner's x, y and z multiplied by the x, y and z of `factor`.
    static func * (triangle: Triangle, factor: SIMD3<Double>) -> Triangle {
        Triangle(vertices: InlineArray { i in triangle.vertices[i] * factor })
    }
}

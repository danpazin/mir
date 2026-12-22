// MapMetalRenderer.swift
// Mir
//
// SPDX-License-Identifier: Apache-2.0
// Copyright © 2026 Daniil Pazin. All rights reserved.
//

import MetalKit
import MirSharedTypes

/// Draws the map with the classic Metal API, for GPUs and simulators without Metal 4.
final class MapMetalRenderer: Renderer {

    // MARK: - Properties

    /// The GPU the renderer draws with.
    let device: MTLDevice
    /// The compiled shaders and settings for drawing the globe, or nil until they're compiled.
    var renderPipelineState: MTLRenderPipelineState?
    /// The camera and the globe to draw.
    var scene = Scene()
    /// The queue that sends each frame's commands to the GPU.
    private let commandQueue: MTLCommandQueue?
    /// A buffer that holds the vertices of all the globe's triangles as a flat array of float3 positions, filled once.
    private let globeBuffer: MTLBuffer?

    // MARK: - Initializers

    /// Creates a renderer that draws with the given GPU.
    init(device: MTLDevice) {
        self.device = device
        commandQueue = device.makeCommandQueue()
        let globeVertices = scene.globe.makeVertices()
        globeBuffer = device.makeBuffer(bytes: globeVertices, length: MemoryLayout<SIMD3<Float>>.stride * globeVertices.count)
    }

    // MARK: - Renderer

    /// Draws the globe into the view's next drawable in one draw call, and presents it.
    func renderFrame(to view: MTKView) {
        guard
            let commandBuffer = commandQueue?.makeCommandBuffer(),
            let renderPassDescriptor = view.currentRenderPassDescriptor,
            let renderEncoder = commandBuffer.makeRenderCommandEncoder(descriptor: renderPassDescriptor),
            let drawable = view.currentDrawable
        else {
            return
        }
        drawGlobe(with: renderEncoder, drawableSize: view.drawableSize)
        renderEncoder.endEncoding()
        commandBuffer.present(drawable)
        commandBuffer.commit()
    }

    // MARK: - Drawing

    /// Draws the globe in one draw call, into the texture the encoder was made for.
    private func drawGlobe(with renderEncoder: MTLRenderCommandEncoder, drawableSize: CGSize) {
        guard
            let renderPipelineState,
            let globeBuffer
        else {
            return
        }
        renderEncoder.setRenderPipelineState(renderPipelineState)
        renderEncoder.setFrontFacing(.counterClockwise)
        renderEncoder.setCullMode(.back)
        var uniforms = Uniforms(camera: scene.camera, drawableSize: drawableSize)
        renderEncoder.setVertexBytes(&uniforms, length: MemoryLayout<Uniforms>.stride, index: 1)
        renderEncoder.setVertexBuffer(globeBuffer, offset: 0, index: 0)
        renderEncoder.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: globeBuffer.length / MemoryLayout<SIMD3<Float>>.stride)
    }
}

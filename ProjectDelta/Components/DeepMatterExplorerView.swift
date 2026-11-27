//
//  DeepMatterExplorerView.swift
//  ProjectDelta
//

import SwiftUI

struct DeepMatterExplorerView: View {
    @State private var currentScale: ScaleLevel = .cellular
    
    // Sub-selections for each scale
    @State private var selectedCell: CellType = .eukaryote
    @State private var selectedAtom: AtomType = .carbon
    @State private var selectedSubatomic: SubatomicType = .proton
    
    // Stage Controls
    @State private var isFullScreen: Bool = false
    @Namespace private var animation
    
    enum ScaleLevel: String, CaseIterable {
        case cellular = "Cellular"
        case atomic = "Atomic"
        case subatomic = "Subatomic"
    }
    
    enum CellType: String, CaseIterable { case eukaryote = "Eukaryote", prokaryote = "Prokaryote" }
    enum AtomType: String, CaseIterable { case carbon = "Carbon Atom", hydrogen = "Hydrogen Atom" }
    enum SubatomicType: String, CaseIterable { case proton = "Proton", electron = "Electron" }
    
    private var currentData: ExplorerData {
        switch currentScale {
        case .cellular: return selectedCell == .eukaryote ? MatterKnowledgeBase.eukaryote : MatterKnowledgeBase.prokaryote
        case .atomic: return selectedAtom == .carbon ? MatterKnowledgeBase.carbon : MatterKnowledgeBase.hydrogen
        case .subatomic: return selectedSubatomic == .proton ? MatterKnowledgeBase.proton : MatterKnowledgeBase.electron
        }
    }
    
    var body: some View {
        GeometryReader { geo in
            let isWide = geo.size.width > 850
            let contentPadding: CGFloat = isWide ? 40 : 20
            let cardSpacing: CGFloat = isWide ? 24 : 16
            
            ZStack {
                // Main Dashboard Layout
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: isWide ? 24 : 20) {
                        Spacer(minLength: isWide ? 20 : 10)
                        
                        // Header
                        VStack(spacing: 8) {
                            Image(systemName: "microscope")
                                .font(.system(size: isWide ? 56 : 48, weight: .light))
                                .foregroundStyle(currentData.baseColor)
                                .shadow(color: currentData.baseColor.opacity(0.6), radius: 8, x: 0, y: 4)
                                .padding(.top, isWide ? 36 : 12)
                            
                            Text("Matter Explorer")
                                .font(.system(size: isWide ? 42 : 32, weight: .heavy, design: .rounded))
                                .tracking(1.2)
                                .foregroundStyle(currentData.baseColor)
                        }
                        .padding(.bottom, 8)
                        
                        // Navigation Controls
                        VStack(spacing: 16) {
                            ScaleSelector(currentScale: $currentScale, isWide: isWide)
                            
                            HStack(spacing: 8) {
                                switch currentScale {
                                case .cellular:
                                    ForEach(CellType.allCases, id: \.self) { type in
                                        SubTabButton(title: type.rawValue, isSelected: selectedCell == type, isWide: isWide, color: currentData.baseColor, namespace: animation) { selectedCell = type }
                                    }
                                case .atomic:
                                    ForEach(AtomType.allCases, id: \.self) { type in
                                        SubTabButton(title: type.rawValue, isSelected: selectedAtom == type, isWide: isWide, color: currentData.baseColor, namespace: animation) { selectedAtom = type }
                                    }
                                case .subatomic:
                                    ForEach(SubatomicType.allCases, id: \.self) { type in
                                        SubTabButton(title: type.rawValue, isSelected: selectedSubatomic == type, isWide: isWide, color: currentData.baseColor, namespace: animation) { selectedSubatomic = type }
                                    }
                                }
                            }
                        }
                        
                        // 3D Stage (Inline Mode)
                        if !isFullScreen {
                            InteractiveStageContainer(
                                scale: currentScale, cell: selectedCell, atom: selectedAtom, subatomic: selectedSubatomic, data: currentData,
                                isWide: isWide, isFullScreen: $isFullScreen
                            )
                            .matchedGeometryEffect(id: "3DStage", in: animation)
                            .padding(.vertical, isWide ? 16 : 8)
                        }
                        
                        // Content Grid
                        if isWide {
                            HStack(alignment: .top, spacing: 32) {
                                VStack(spacing: cardSpacing) { explanationBox(isWide: true) }
                                VStack(spacing: cardSpacing) {
                                    statsBox(isWide: true)
                                    misconceptionBox(isWide: true)
                                }
                            }
                        } else {
                            VStack(spacing: cardSpacing) {
                                statsBox(isWide: false)
                                explanationBox(isWide: false)
                                misconceptionBox(isWide: false)
                            }
                        }
                        
                        Spacer(minLength: isWide ? 60 : 40)
                    }
                    .padding(.horizontal, contentPadding)
                    .frame(maxWidth: 1400)
                    .frame(minHeight: geo.size.height)
                    .frame(maxWidth: .infinity)
                    .opacity(isFullScreen ? 0 : 1)
                }
                
                // Full Screen 3D Stage Overlay
                if isFullScreen {
                    Color.black.ignoresSafeArea()
                        .transition(.opacity)
                    
                    InteractiveStageContainer(
                        scale: currentScale, cell: selectedCell, atom: selectedAtom, subatomic: selectedSubatomic, data: currentData,
                        isWide: isWide, isFullScreen: $isFullScreen
                    )
                    .matchedGeometryEffect(id: "3DStage", in: animation)
                    .ignoresSafeArea()
                    .zIndex(100)
                }
            }
        }
        .navigationTitle("Matter Explorer")
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
        .sensoryFeedback(.selection, trigger: currentScale)
        .sensoryFeedback(.selection, trigger: selectedCell)
        .sensoryFeedback(.selection, trigger: selectedAtom)
        .sensoryFeedback(.selection, trigger: selectedSubatomic)
    }
    
    // MARK: - View Components
    
    private func statsBox(isWide: Bool) -> some View {
        ExplorerCard(baseColor: currentData.baseColor, isWide: isWide) {
            VStack(spacing: isWide ? 16 : 12) {
                ExplorerRow(title: "Entity Classification", value: currentData.subtitle)
                ExplorerRow(title: "Approximate Scale", value: currentData.size)
                ExplorerRow(title: "Core Characteristic", value: currentData.coreTrait)
            }
        }
    }
    
    private func explanationBox(isWide: Bool) -> some View {
        ExplorerCard(title: "Scientific Overview", icon: "books.vertical.fill", baseColor: currentData.baseColor, isWide: isWide) {
            VStack(alignment: .leading, spacing: 16) {
                Text(currentData.overview)
                    .font(.system(size: isWide ? 16 : 15, weight: .regular, design: .rounded))
                    .lineSpacing(6)
                    .foregroundStyle(.primary.opacity(0.95))
                    .fixedSize(horizontal: false, vertical: true)
                
                Text(currentData.mechanics)
                    .font(.system(size: isWide ? 16 : 15, weight: .regular, design: .rounded))
                    .lineSpacing(6)
                    .foregroundStyle(.primary.opacity(0.75))
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
    
    private func misconceptionBox(isWide: Bool) -> some View {
        ExplorerCard(title: "Clearing Up Confusion", icon: "exclamationmark.triangle.fill", baseColor: currentData.baseColor, isWide: isWide) {
            Text(currentData.misconception)
                .font(.system(size: isWide ? 16 : 15, weight: .medium, design: .rounded))
                .lineSpacing(6)
                .foregroundStyle(.primary.opacity(0.9))
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

// MARK: - Reusable UI Framework

private struct ScaleSelector: View {
    @Binding var currentScale: DeepMatterExplorerView.ScaleLevel
    let isWide: Bool
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(DeepMatterExplorerView.ScaleLevel.allCases, id: \.self) { scale in
                Button(action: {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) { currentScale = scale }
                }) {
                    Text(scale.rawValue)
                        .font(.system(isWide ? .headline : .subheadline, design: .rounded, weight: .bold))
                        .padding(.vertical, 14)
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(currentScale == scale ? .primary : .secondary)
                        .contentShape(Rectangle())
                        .background(
                            Rectangle()
                                .fill(currentScale == scale ? Color.primary.opacity(0.12) : Color.clear)
                        )
                }
                .buttonStyle(.plain)
                
                if scale != .subatomic {
                    Divider().frame(height: 24)
                }
            }
        }
        .background(RoundedRectangle(cornerRadius: 16).fill(.ultraThinMaterial))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(.secondary.opacity(0.2), lineWidth: 1.5))
    }
}

private struct SubTabButton: View {
    let title: String
    let isSelected: Bool
    let isWide: Bool
    let color: Color
    var namespace: Namespace.ID
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(isWide ? .title3 : .headline, design: .rounded, weight: .bold))
                .padding(.vertical, isWide ? 14 : 12)
                .frame(maxWidth: .infinity)
                .foregroundStyle(isSelected ? .white : .secondary)
                .contentShape(Capsule())
                .background(
                    ZStack {
                        if isSelected {
                            color.clipShape(Capsule())
                                .matchedGeometryEffect(id: "SubTabPill", in: namespace)
                                .shadow(color: color.opacity(0.6), radius: 8, y: 3)
                        } else {
                            Capsule().fill(.ultraThinMaterial)
                        }
                    }
                )
                .overlay(Capsule().stroke(isSelected ? .clear : .secondary.opacity(0.18), lineWidth: 1.5))
        }
        .buttonStyle(.plain)
    }
}

fileprivate struct ExplorerRow: View {
    let title: String
    let value: String
    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title).font(.system(.subheadline, design: .rounded, weight: .semibold)).foregroundStyle(.secondary)
            Spacer()
            Text(value).font(.system(.headline, design: .rounded, weight: .heavy)).foregroundStyle(.primary).fixedSize(horizontal: false, vertical: true)
        }
    }
}

fileprivate struct ExplorerCard<Content: View>: View {
    var title: String? = nil
    var icon: String? = nil
    var baseColor: Color
    var isWide: Bool
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        VStack(alignment: .leading, spacing: isWide ? 20 : 16) {
            if let title = title, let icon = icon {
                HStack(spacing: 12) {
                    Image(systemName: icon).font(.title2.weight(.bold)).foregroundStyle(baseColor).shadow(color: baseColor.opacity(0.4), radius: 4, y: 2)
                    Text(title).font(.title2.weight(.heavy)).foregroundStyle(.primary).fixedSize(horizontal: false, vertical: true)
                }
                Divider().opacity(0.5)
            }
            content().frame(maxWidth: .infinity, alignment: .topLeading)
        }
        .padding(isWide ? 32 : 24)
        .background(
            ZStack {
                Rectangle().fill(.regularMaterial)
                LinearGradient(colors: [baseColor.opacity(0.08), .clear], startPoint: .topLeading, endPoint: .bottomTrailing)
            }
        )
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 28, style: .continuous).stroke(baseColor.opacity(0.25), lineWidth: 1.5))
    }
}

// MARK: - Hardware-Accelerated 3D Stage Container

fileprivate struct InteractiveStageContainer: View {
    let scale: DeepMatterExplorerView.ScaleLevel
    let cell: DeepMatterExplorerView.CellType
    let atom: DeepMatterExplorerView.AtomType
    let subatomic: DeepMatterExplorerView.SubatomicType
    let data: ExplorerData
    let isWide: Bool
    @Binding var isFullScreen: Bool
    
    // Global Matrix State
    @State private var dragTotal: CGSize = .zero
    @State private var dragDelta: CGSize = .zero
    @State private var isDragging: Bool = false
    
    @State private var zoomLevel: CGFloat = 1.0
    @State private var finalZoom: CGFloat = 1.0
    
    var pitch: Double { Double(combinedDrag.height / -4) }
    var yaw: Double { Double(combinedDrag.width / 4) }
    var totalZoom: CGFloat { min(max(finalZoom * zoomLevel, 0.5), 3.5) }
    var combinedDrag: CGSize { CGSize(width: dragTotal.width + dragDelta.width, height: dragTotal.height + dragDelta.height) }
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            // 3D Canvas Background
            RoundedRectangle(cornerRadius: isFullScreen ? 0 : 32, style: .continuous)
                .fill(Color.black.opacity(isFullScreen ? 0.95 : 0.8))
            
            RadialGradient(colors: [data.baseColor.opacity(isFullScreen ? 0.3 : 0.2), .clear], center: .center, startRadius: 20, endRadius: isWide ? 600 : 350)
                .clipShape(RoundedRectangle(cornerRadius: isFullScreen ? 0 : 32, style: .continuous))
            
            // The Live 3D Model Stage using TimelineView for 120Hz optimized rendering
            TimelineView(.animation) { timeline in
                let time = timeline.date.timeIntervalSinceReferenceDate
                
                ZStack {
                    switch scale {
                    case .cellular:
                        Cellular3DModel(type: cell, pitch: pitch, yaw: yaw, time: time, isWide: isWide, color: data.baseColor)
                    case .atomic:
                        Atomic3DModel(type: atom, pitch: pitch, yaw: yaw, time: time, isWide: isWide, color: data.baseColor)
                    case .subatomic:
                        Subatomic3DModel(type: subatomic, pitch: pitch, yaw: yaw, time: time, isWide: isWide, color: data.baseColor)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .scaleEffect(totalZoom)
                // DELIBERATELY REMOVED global rotation3DEffect to prevent 2D canvas pancake squashing!
            }
            .animation(.interactiveSpring(response: 0.3, dampingFraction: 0.6), value: dragDelta)
            .animation(.interactiveSpring(response: 0.4, dampingFraction: 0.7), value: zoomLevel)
            .clipped()
            
            // Multi-Touch Interaction Surface
            Color.white.opacity(0.001)
                .contentShape(Rectangle())
                .gesture(
                    SimultaneousGesture(
                        DragGesture()
                            .onChanged { value in
                                isDragging = true
                                dragDelta = value.translation
                            }
                            .onEnded { value in
                                isDragging = false
                                dragTotal.width += value.translation.width
                                dragTotal.height += value.translation.height
                                dragDelta = .zero
                            },
                        MagnifyGesture()
                            .onChanged { value in zoomLevel = value.magnification }
                            .onEnded { value in
                                finalZoom = min(max(finalZoom * value.magnification, 0.5), 3.5)
                                zoomLevel = 1.0
                            }
                    )
                )
            
            // UI Overlay: Full Screen Toggle
            Button(action: {
                withAnimation(.spring(response: 0.5, dampingFraction: 0.75)) {
                    isFullScreen.toggle()
                }
            }) {
                Image(systemName: isFullScreen ? "arrow.down.right.and.arrow.up.left" : "arrow.up.left.and.arrow.down.right")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.white)
                    .padding(14)
                    .background(.ultraThinMaterial)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(.white.opacity(0.3), lineWidth: 1))
            }
            .padding(isWide ? 24 : 16)
            
            // UI Overlay: Interaction Hint (Bottom Left)
            VStack {
                Spacer()
                HStack {
                    HStack(spacing: 10) {
                        Image(systemName: "hand.draw.fill")
                        Text("Pan & Pinch")
                            .font(.system(.subheadline, design: .rounded, weight: .bold))
                    }
                    .foregroundStyle(.white.opacity(0.95))
                    .padding(.horizontal, 18)
                    .padding(.vertical, 14)
                    .background(Capsule().fill(.ultraThinMaterial))
                    .overlay(Capsule().stroke(.white.opacity(0.3), lineWidth: 1.5))
                    
                    Spacer()
                }
                .padding(isWide ? 24 : 16)
                .opacity(isDragging ? 0 : 1)
                .animation(.easeInOut, value: isDragging)
            }
        }
        .frame(height: isFullScreen ? nil : (isWide ? 520 : 380))
        .clipShape(RoundedRectangle(cornerRadius: isFullScreen ? 0 : 32, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: isFullScreen ? 0 : 32, style: .continuous).stroke(data.baseColor.opacity(0.35), lineWidth: 2))
    }
}

// MARK: - True Volumetric 3D Models

fileprivate struct Cellular3DModel: View {
    let type: DeepMatterExplorerView.CellType
    let pitch: Double
    let yaw: Double
    let time: TimeInterval
    let isWide: Bool
    let color: Color
    
    var body: some View {
        let scaleMulti = isWide ? 1.4 : 1.0
        let slowPhase = time * 0.5
        
        // Spherical Parallax Projections - Bound by Trigonometry to prevent detaching
        let pX = CGFloat(sin(yaw * .pi / 180))
        let pY = CGFloat(sin(pitch * .pi / 180))
        
        ZStack {
            if type == .eukaryote {
                // Back Membrane (Deep Z)
                Circle()
                    .fill(RadialGradient(colors: [.teal.opacity(0.1), .cyan.opacity(0.2), .black.opacity(0.8)], center: .center, startRadius: 0, endRadius: 160 * scaleMulti))
                    .frame(width: 320 * scaleMulti)
                    .offset(x: pX * -50 * scaleMulti, y: pY * -50 * scaleMulti)
                
                // Endoplasmic Reticulum (Volumetric Offsets)
                ForEach(0..<4) { i in
                    let depth = (-20.0 + Double(i) * 15.0) * scaleMulti
                    Circle()
                        .stroke(LinearGradient(colors: [.purple.opacity(0.6), .indigo.opacity(0.2)], startPoint: .top, endPoint: .bottom), lineWidth: 6 * scaleMulti)
                        .frame(width: (150 * scaleMulti) + CGFloat(i*35))
                        .scaleEffect(x: 1.0 + (sin(slowPhase + Double(i)) * 0.04), y: 1.0 + (cos(slowPhase + Double(i)) * 0.04))
                        .offset(x: pX * depth, y: pY * depth)
                }
                
                // Mitochondria scattered in 3D Space (Mid Z)
                Group {
                    VolumetricMitochondrion(scale: scaleMulti).offset(x: 80 * scaleMulti, y: 60 * scaleMulti).rotationEffect(.degrees(30))
                    VolumetricMitochondrion(scale: scaleMulti).offset(x: -90 * scaleMulti, y: -30 * scaleMulti).rotationEffect(.degrees(-50))
                    VolumetricMitochondrion(scale: scaleMulti).offset(x: 20 * scaleMulti, y: -110 * scaleMulti).rotationEffect(.degrees(70))
                }
                .offset(x: pX * 25 * scaleMulti, y: pY * 25 * scaleMulti)
                
                // Core Nucleus (High Z)
                ZStack {
                    Circle()
                        .fill(RadialGradient(colors: [.indigo, .black.opacity(0.9)], center: .center, startRadius: 0, endRadius: 70 * scaleMulti))
                        .frame(width: 140 * scaleMulti)
                        .overlay(Circle().stroke(LinearGradient(colors: [.purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 3))
                    
                    Circle()
                        .fill(RadialGradient(colors: [.white, .blue], center: .center, startRadius: 0, endRadius: 20 * scaleMulti))
                        .frame(width: 40 * scaleMulti)
                }
                .offset(x: pX * 50 * scaleMulti, y: pY * 50 * scaleMulti)
                
                // Front Membrane Glass (Maximum Z)
                Circle()
                    .stroke(LinearGradient(colors: [.cyan.opacity(0.8), .blue.opacity(0.1)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 4)
                    .frame(width: 320 * scaleMulti)
                    .background(Circle().fill(.cyan.opacity(0.05)))
                    .offset(x: pX * 80 * scaleMulti, y: pY * 80 * scaleMulti)
                
            } else {
                // Prokaryote Model Parallax
                Path { path in
                    path.move(to: CGPoint(x: 0, y: 0))
                    path.addCurve(to: CGPoint(x: -120 * scaleMulti, y: 60 * scaleMulti), control1: CGPoint(x: -50 * scaleMulti, y: -60 * scaleMulti), control2: CGPoint(x: -80 * scaleMulti, y: 120 * scaleMulti))
                    path.addCurve(to: CGPoint(x: -220 * scaleMulti, y: -30 * scaleMulti), control1: CGPoint(x: -160 * scaleMulti, y: 0), control2: CGPoint(x: -180 * scaleMulti, y: -90 * scaleMulti))
                }
                .stroke(LinearGradient(colors: [.mint, .clear], startPoint: .leading, endPoint: .trailing), style: StrokeStyle(lineWidth: 8 * scaleMulti, lineCap: .round))
                .offset(x: -110 * scaleMulti + (pX * -40 * scaleMulti), y: pY * -40 * scaleMulti)
                .rotationEffect(.degrees(sin(time * 4) * 8))
                
                ZStack {
                    Capsule()
                        .fill(Color.mint.opacity(0.15))
                        .frame(width: 280 * scaleMulti, height: 130 * scaleMulti)
                    
                    Capsule()
                        .fill(LinearGradient(colors: [.green.opacity(0.85), .teal.opacity(0.65)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(width: 250 * scaleMulti, height: 110 * scaleMulti)
                        .overlay(Capsule().stroke(Color.white.opacity(0.5), lineWidth: 4))
                }
                .offset(x: pX * 15 * scaleMulti, y: pY * 15 * scaleMulti)
                
                TangledDNAPath()
                    .stroke(LinearGradient(colors: [.purple, .pink, .orange], startPoint: .top, endPoint: .bottom), style: StrokeStyle(lineWidth: 5 * scaleMulti, lineCap: .round))
                    .frame(width: 140 * scaleMulti, height: 70 * scaleMulti)
                    .rotationEffect(.degrees(cos(time * 2) * 6))
                    .offset(x: pX * 50 * scaleMulti, y: pY * 50 * scaleMulti)
            }
        }
    }
}

fileprivate struct VolumetricMitochondrion: View {
    let scale: CGFloat
    var body: some View {
        ZStack {
            Capsule()
                .fill(LinearGradient(colors: [.orange, .red.opacity(0.7)], startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(width: 70 * scale, height: 32 * scale)
                .overlay(Capsule().stroke(Color.white.opacity(0.4), lineWidth: 2))
            
            Path { path in
                path.move(to: CGPoint(x: 12 * scale, y: 6 * scale))
                path.addLine(to: CGPoint(x: 25 * scale, y: 26 * scale))
                path.addLine(to: CGPoint(x: 38 * scale, y: 6 * scale))
                path.addLine(to: CGPoint(x: 50 * scale, y: 26 * scale))
                path.addLine(to: CGPoint(x: 62 * scale, y: 6 * scale))
            }
            .stroke(Color.yellow.opacity(0.9), style: StrokeStyle(lineWidth: 2 * scale, lineCap: .round, lineJoin: .round))
            .frame(width: 70 * scale, height: 32 * scale)
        }
    }
}

fileprivate struct TangledDNAPath: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height
        path.move(to: CGPoint(x: w*0.1, y: h*0.5))
        path.addCurve(to: CGPoint(x: w*0.9, y: h*0.2), control1: CGPoint(x: w*0.3, y: h*0.1), control2: CGPoint(x: w*0.7, y: h*1.0))
        path.addCurve(to: CGPoint(x: w*0.5, y: h*0.8), control1: CGPoint(x: w*1.1, y: -h*0.2), control2: CGPoint(x: w*0.8, y: h*0.9))
        path.addCurve(to: CGPoint(x: w*0.1, y: h*0.5), control1: CGPoint(x: w*0.2, y: h*0.7), control2: CGPoint(x: -w*0.1, y: h*0.3))
        return path
    }
}

fileprivate struct Atomic3DModel: View {
    let type: DeepMatterExplorerView.AtomType
    let pitch: Double
    let yaw: Double
    let time: TimeInterval
    let isWide: Bool
    let color: Color
    
    var body: some View {
        let scaleMulti = isWide ? 1.4 : 1.0
        let phase = time * 80.0 // Velocity of orbit
        
        let pX = CGFloat(sin(yaw * .pi / 180))
        let pY = CGFloat(sin(pitch * .pi / 180))
        
        ZStack {
            if type == .carbon {
                ForEach(0..<3) { i in
                    let ringYaw = Double(i) * 60.0
                    ZStack {
                        Ellipse() // Orbital Track
                            .stroke(color.opacity(0.4), lineWidth: 3)
                            .frame(width: 320 * scaleMulti, height: 100 * scaleMulti)
                        
                        Circle() // Electron Point Particle
                            .fill(RadialGradient(colors: [.cyan, .blue], center: .center, startRadius: 0, endRadius: 14 * scaleMulti))
                            .frame(width: 14 * scaleMulti)
                            .offset(x: 160 * scaleMulti)
                            .rotationEffect(.degrees(phase))
                    }
                    // Apply explicit 3D rotation ONLY to the flat orbital tracks
                    .rotation3DEffect(.degrees(65), axis: (x: 1, y: 0, z: 0))
                    .rotation3DEffect(.degrees(ringYaw), axis: (x: 0, y: 1, z: 0))
                    .rotation3DEffect(.degrees(pitch), axis: (x: 1, y: 0, z: 0))
                    .rotation3DEffect(.degrees(yaw), axis: (x: 0, y: 1, z: 0))
                }
                
                // Nucleus is shielded from rotation3DEffect to remain volumetric spheres
                NucleonCluster(protons: 6, neutrons: 6, scale: scaleMulti)
                    .offset(x: pX * 25 * scaleMulti, y: pY * 25 * scaleMulti)
                
            } else {
                ZStack {
                    RadialGradient(colors: [.cyan.opacity(0.3), .blue.opacity(0.1), .clear], center: .center, startRadius: 10, endRadius: 180 * scaleMulti)
                        .frame(width: 360 * scaleMulti)
                        .scaleEffect(1.0 + (sin(phase * .pi / 180) * 0.05))
                        .offset(x: pX * -20 * scaleMulti, y: pY * -20 * scaleMulti)
                    
                    Circle()
                        .fill(RadialGradient(colors: [.cyan, .blue], center: .center, startRadius: 0, endRadius: 14 * scaleMulti))
                        .frame(width: 14 * scaleMulti)
                        .offset(x: 120 * scaleMulti)
                        .rotationEffect(.degrees(phase * 2))
                        .rotation3DEffect(.degrees(pitch), axis: (x: 1, y: 0, z: 0))
                        .rotation3DEffect(.degrees(yaw), axis: (x: 0, y: 1, z: 0))
                    
                    NucleonCluster(protons: 1, neutrons: 0, scale: scaleMulti * 1.5)
                        .offset(x: pX * 30 * scaleMulti, y: pY * 30 * scaleMulti)
                }
            }
        }
    }
}

fileprivate struct NucleonCluster: View {
    let protons: Int
    let neutrons: Int
    let scale: CGFloat
    
    var body: some View {
        let total = protons + neutrons
        ZStack {
            Circle()
                .fill(RadialGradient(colors: [.orange.opacity(0.5), .clear], center: .center, startRadius: 0, endRadius: 70 * scale))
                .frame(width: 90 * scale)
            
            ForEach(0..<total, id: \.self) { i in
                let isProton = i % 2 == 0
                let size = 26.0 * scale
                let offsetMax = 18.0 * scale
                
                let seedX = Double(i * 13 % 17) / 17.0
                let seedY = Double(i * 7 % 19) / 19.0
                
                Circle()
                    .fill(RadialGradient(
                        colors: [isProton ? .red : .teal, .black.opacity(0.85)],
                        center: .topLeading, startRadius: 0, endRadius: size
                    ))
                    .frame(width: size, height: size)
                    .overlay(Circle().stroke(Color.white.opacity(0.3), lineWidth: 1))
                    .offset(
                        x: (seedX * 2 - 1) * offsetMax,
                        y: (seedY * 2 - 1) * offsetMax
                    )
            }
        }
    }
}

fileprivate struct Subatomic3DModel: View {
    let type: DeepMatterExplorerView.SubatomicType
    let pitch: Double
    let yaw: Double
    let time: TimeInterval
    let isWide: Bool
    let color: Color
    
    var body: some View {
        let scaleMulti = isWide ? 1.4 : 1.0
        let jitterPhase = sin(time * 30)
        
        let pX = CGFloat(sin(yaw * .pi / 180))
        let pY = CGFloat(sin(pitch * .pi / 180))
        
        ZStack {
            if type == .proton {
                Path { path in
                    path.move(to: CGPoint(x: 0, y: -70 * scaleMulti))
                    path.addQuadCurve(to: CGPoint(x: -65 * scaleMulti, y: 50 * scaleMulti), control: CGPoint(x: -25 * scaleMulti, y: 0))
                    path.addQuadCurve(to: CGPoint(x: 65 * scaleMulti, y: 50 * scaleMulti), control: CGPoint(x: 0, y: 75 * scaleMulti))
                    path.addQuadCurve(to: CGPoint(x: 0, y: -70 * scaleMulti), control: CGPoint(x: 25 * scaleMulti, y: 0))
                }
                .stroke(LinearGradient(colors: [.red, .green, .blue, .red], startPoint: .top, endPoint: .bottom), style: StrokeStyle(lineWidth: 12 * scaleMulti, lineCap: .round, lineJoin: .round))
                .rotationEffect(.degrees(jitterPhase * 4))
                .scaleEffect(1.0 + (jitterPhase * 0.02))
                .rotation3DEffect(.degrees(pitch), axis: (x: 1, y: 0, z: 0)) // Real 3D rotation for flux tubes
                .rotation3DEffect(.degrees(yaw), axis: (x: 0, y: 1, z: 0))
                
                ZStack {
                    QuarkNode(symbol: "u", color: .red, scale: scaleMulti)
                        .offset(x: pX * 45 * scaleMulti, y: -70 * scaleMulti + (pY * 45 * scaleMulti))
                    
                    QuarkNode(symbol: "u", color: .green, scale: scaleMulti)
                        .offset(x: -65 * scaleMulti + (pX * -25 * scaleMulti), y: 50 * scaleMulti + (pY * -25 * scaleMulti))
                    
                    QuarkNode(symbol: "d", color: .blue, scale: scaleMulti)
                        .offset(x: 65 * scaleMulti + (pX * 15 * scaleMulti), y: 50 * scaleMulti + (pY * 15 * scaleMulti))
                }
                
            } else {
                ZStack {
                    ForEach(0..<10) { i in
                        let depth = (-30.0 + Double(i) * 10.0) * scaleMulti
                        Circle()
                            .stroke(LinearGradient(colors: [.purple, .indigo.opacity(0.1)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 8 * scaleMulti)
                            .frame(width: CGFloat(i*40) * scaleMulti)
                            .scaleEffect(1.0 + (sin(time * 3 + Double(i)) * 0.05))
                            .opacity(1.0 - (Double(i) * 0.1))
                            .offset(x: pX * depth, y: pY * depth)
                    }
                    
                    Circle()
                        .fill(RadialGradient(colors: [.white, .purple, .clear], center: .center, startRadius: 0, endRadius: 20 * scaleMulti))
                        .frame(width: 40 * scaleMulti)
                        .offset(x: pX * 60 * scaleMulti, y: pY * 60 * scaleMulti)
                }
            }
        }
    }
}

fileprivate struct QuarkNode: View {
    let symbol: String
    let color: Color
    let scale: CGFloat
    
    var body: some View {
        ZStack {
            Circle()
                .fill(RadialGradient(colors: [color.opacity(0.9), .black.opacity(0.95)], center: .topLeading, startRadius: 0, endRadius: 30 * scale))
                .frame(width: 60 * scale)
                .overlay(
                    Circle().stroke(LinearGradient(colors: [.white.opacity(0.6), .clear], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 2)
                )
            
            Text(symbol)
                .font(.system(size: 26 * scale, weight: .black, design: .rounded))
                .foregroundStyle(.white.opacity(0.95))
        }
    }
}

// MARK: - Data Models

fileprivate struct ExplorerData {
    let title: String
    let subtitle: String
    let baseColor: Color
    let overview: String
    let mechanics: String
    let misconception: String
    let size: String
    let coreTrait: String
}

fileprivate struct MatterKnowledgeBase {
    static let eukaryote = ExplorerData(
        title: "Eukaryote", subtitle: "Complex Biological Cell", baseColor: .teal,
        overview: "Eukaryotes are highly compartmentalized structures forming the basis of all complex life (animals, plants, fungi). They are defined by possessing a highly secure 'Nucleus' that envelops and protects their DNA.",
        mechanics: "Internally, they operate like a massive mechanized city. Organelles like Mitochondria generate ATP energy, while the Endoplasmic Reticulum acts as a manufacturing plant. These components are suspended in a fluid matrix called the cytoplasm.",
        misconception: "Many believe 'Eukaryote' means 'multi-cellular organism.' However, there are billions of single-celled Eukaryotes (like yeast, amoebas, and paramecia). If it has a defined nucleus, it is a Eukaryote.",
        size: "10 – 100 μm", coreTrait: "Membrane-bound Nucleus"
    )
    
    static let prokaryote = ExplorerData(
        title: "Prokaryote", subtitle: "Simple Biological Cell", baseColor: .mint,
        overview: "Prokaryotes (bacteria and archaea) are the oldest, most resilient forms of life. They lack internal walls entirely—there is no nucleus, meaning their DNA floats freely in an open 'studio apartment' structure.",
        mechanics: "Because they do not have to copy complex internal organelles, Prokaryotes can reproduce via binary fission at staggering speeds. Many feature a whip-like 'Flagellum' motor that allows them to swim through fluids.",
        misconception: "People dismiss bacteria as 'inferior' because they are simple. In reality, their simplicity is their ultimate evolutionary advantage. They adapt rapidly, survive extreme radiation/heat, and outnumber all other living things combined.",
        size: "0.1 – 5.0 μm", coreTrait: "Free-floating DNA"
    )
    
    static let carbon = ExplorerData(
        title: "Carbon", subtitle: "Atomic Element (Z = 6)", baseColor: .orange,
        overview: "Carbon is the undisputed king of the periodic table when it comes to life. It contains 6 protons, 6 neutrons, and 6 electrons. Because it has exactly 4 valence electrons in its outer shell, it can form 4 simultaneous covalent bonds.",
        mechanics: "This 4-bond capability allows Carbon to act as a multi-directional connector, building massive, endlessly complex, 3D molecular chains (like DNA, proteins, and diamonds). Without Carbon's unique geometry, biology as we know it is impossible.",
        misconception: "We often draw atoms looking like solar systems with electrons orbiting in perfect flat rings. In reality, electrons exist in 3D 'probability clouds' (orbitals) where they teleport around the nucleus in shapes resembling spheres and dumbbells.",
        size: "140 Picometers", coreTrait: "Tetravalent (4 Bonds)"
    )
    
    static let hydrogen = ExplorerData(
        title: "Hydrogen", subtitle: "Atomic Element (Z = 1)", baseColor: .blue,
        overview: "Hydrogen is the first, lightest, and most wildly abundant element in the universe, accounting for roughly 75% of all normal matter. In its most common form, it consists of just one single proton and one orbiting electron.",
        mechanics: "Because it lacks any neutrons, Hydrogen is incredibly lightweight and reactive. In the intense heat and gravity of stars, Hydrogen atoms are violently smashed together (Nuclear Fusion) to create Helium, releasing the light and heat that powers the cosmos.",
        misconception: "People often think Hydrogen gas is highly explosive on its own. It is actually highly flammable, but it strictly requires Oxygen to burn. In the vacuum of space, a cloud of pure Hydrogen cannot catch fire.",
        size: "53 Picometers", coreTrait: "No Neutrons"
    )
    
    static let proton = ExplorerData(
        title: "Proton", subtitle: "Subatomic Hadron", baseColor: .red,
        overview: "The proton is a massive, positively charged particle that anchors the atomic nucleus. The exact number of protons an atom possesses is its 'Atomic Number', which permanently defines its fundamental identity as an element.",
        mechanics: "A proton is not a solid sphere. It is a chaotic, bubbling cauldron made of three fundamental 'quarks' (two Up, one Down). These quarks are bound together by an incredibly powerful elastic force carried by particles called 'Gluons'.",
        misconception: "You might assume a proton's mass comes from its quarks. Astonishingly, the quarks only account for 1% of the proton's mass. The other 99% of the mass is literally just the pure kinetic and binding energy of the gluons holding it together (E=mc²).",
        size: "0.84 Femtometers", coreTrait: "Defines the Element"
    )
    
    static let electron = ExplorerData(
        title: "Electron", subtitle: "Fundamental Lepton", baseColor: .purple,
        overview: "The electron is a negatively charged, fundamental particle. It is nearly 2,000 times lighter than a proton. Electrons swarm around the nucleus and are entirely responsible for electricity, magnetism, and all chemical bonding.",
        mechanics: "Unlike protons, electrons are truly elementary—they have no smaller internal parts. Under quantum mechanics, they exist in a state of 'wave-particle duality', acting as both a solid point and a smeared-out wave simultaneously.",
        misconception: "When you flip a light switch, electrons do not zoom from the power plant to your house at the speed of light. The physical electrons in the wire move at a crawl (less than a millimeter per second). It is the electromagnetic energy wave that travels near light speed.",
        size: "Point Particle (Zero)", coreTrait: "Wave-Particle Duality"
    )
}

#Preview {
    NavigationStack {
        DeepMatterExplorerView()
            .preferredColorScheme(.dark)
    }
} 

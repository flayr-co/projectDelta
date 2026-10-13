//
//  InteractiveCellsView.swift
//  ProjectDelta
//
//  Created by Jake Meissner on 10/10/26.
//


//
//  InteractiveCellsView.swift
//  ProjectDelta
//

import SwiftUI

struct InteractiveCellsView: View {
    @State private var selectedCard: CellType = .prokaryote
    @Namespace private var animation
    
    enum CellType: String, CaseIterable {
        case prokaryote = "Prokaryotic"
        case eukaryote = "Eukaryotic"
        
        var tabName: String { return self.rawValue }
    }
    
    struct CellComponent: Hashable {
        let name: String
        let function: String
        let color: Color
    }
    
    private struct CellDetails {
        let name: String
        let icon: String
        let baseColor: Color
        let gradientColors: [Color]
        
        let sizeRange: String
        let dnaStructure: String
        let age: String
        
        let overview: String
        let analogy: String
        let mechanics: String
        let misconception: String
        
        let parts: [CellComponent]
    }
    
    private var currentCell: CellDetails {
        switch selectedCard {
        case .prokaryote:
            return CellDetails(
                name: "Prokaryote",
                icon: "capsule.fill",
                baseColor: .mint,
                gradientColors: [.mint, .teal, .green],
                sizeRange: "0.1 – 5.0 μm",
                dnaStructure: "Circular (Free-floating)",
                age: "~3.5 Billion Years",
                overview: "Prokaryotes (bacteria and archaea) are the oldest, simplest, and most abundant forms of life on Earth. They lack a defined nucleus and membrane-bound organelles, meaning all of their life processes happen openly in the cellular fluid.",
                analogy: "Think of a Prokaryotic cell as a 'studio apartment'. There are no interior walls separating the kitchen, bedroom, or living room. Everything you need to live is in one open, highly efficient space.",
                mechanics: "Because they are incredibly small and lack complex internal transport systems, prokaryotes can reproduce at staggering speeds via binary fission. Their DNA is a single, tangled circular loop residing in a region called the 'nucleoid.'",
                misconception: "People often dismiss bacteria as 'primitive' or 'inferior' because they are simple. In reality, their simplicity is their greatest evolutionary advantage. They mutate and adapt rapidly, inhabit the most extreme environments on Earth, and outnumber all other living things combined.",
                parts: [
                    CellComponent(name: "Nucleoid", function: "Tangled circular DNA", color: .purple),
                    CellComponent(name: "Flagellum", function: "Whip-like motor for movement", color: .mint),
                    CellComponent(name: "Cell Wall", function: "Rigid outer armor", color: .teal)
                ]
            )
        case .eukaryote:
            return CellDetails(
                name: "Eukaryote",
                icon: "record.circle.fill",
                baseColor: .indigo,
                gradientColors: [.indigo, .blue, .purple],
                sizeRange: "10 – 100 μm",
                dnaStructure: "Linear (Inside Nucleus)",
                age: "~2.0 Billion Years",
                overview: "Eukaryotes are the foundation of all complex life—including humans, animals, plants, and fungi. They are characterized by a highly organized internal structure featuring a protective nucleus and specialized membrane-bound organelles.",
                analogy: "Think of a Eukaryotic cell as a 'massive manufacturing plant'. It is highly compartmentalized. There is a secure CEO's office (Nucleus) where the blueprints are kept, and specialized rooms (Mitochondria, Golgi) strictly dedicated to power generation and shipping.",
                mechanics: "Eukaryotic DNA is structured in linear chromosomes protected inside a double-membrane nucleus. To generate the immense energy required for such a large cell, eukaryotes rely on Mitochondria—ancient bacteria that were engulfed billions of years ago in a symbiotic relationship.",
                misconception: "A common mistake is thinking that 'eukaryote' just means 'multi-cellular animals.' However, plenty of eukaryotes are single-celled organisms! Yeast, amoebas, and paramecia are all single-celled eukaryotes because they contain a true nucleus.",
                parts: [
                    CellComponent(name: "Nucleus", function: "Secure DNA vault", color: .blue),
                    CellComponent(name: "Mitochondria", function: "ATP Energy generators", color: .orange),
                    CellComponent(name: "Cytoplasm", function: "Internal fluid matrix", color: .indigo)
                ]
            )
        }
    }

    var body: some View {
        GeometryReader { geo in
            let isWide = geo.size.width > 850
            let contentPadding: CGFloat = isWide ? 32 : 18
            let cardSpacing: CGFloat = isWide ? 16 : 14
            
            #if os(macOS)
            let topClearance: CGFloat = 48
            #else
            let topClearance: CGFloat = isWide ? 28 : 12
            #endif
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: isWide ? 18 : 16) {
                    
                    // Header
                    VStack(spacing: 4) {
                        Image(systemName: currentCell.icon)
                            .font(.system(size: isWide ? 44 : 36, weight: .light))
                            .foregroundStyle(currentCell.baseColor)
                            .shadow(color: currentCell.baseColor.opacity(0.8), radius: 8, x: 0, y: 3)
                            .symbolEffect(.pulse, value: selectedCard)
                        
                        Text("Cellular Architecture")
                            .font(.system(size: isWide ? 32 : 26, weight: .heavy, design: .rounded))
                            .tracking(1.1)
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                            .foregroundStyle(currentCell.baseColor)
                            .contentTransition(.numericText())
                    }
                    .padding(.top, topClearance)
                    .padding(.bottom, 6)
                    
                    // Unified Segmented Control Strip
                    HStack(spacing: 8) {
                        ForEach(CellType.allCases, id: \.self) { cell in
                            CellTabButton(
                                cell: cell,
                                isSelected: selectedCard == cell,
                                isWide: isWide,
                                activeColor: currentCell.baseColor,
                                namespace: animation
                            ) {
                                withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                                    selectedCard = cell
                                }
                            }
                        }
                    }
                    .padding(.bottom, 4)
                    
                    // Adaptive Two-Column Content Grid
                    if isWide {
                        HStack(alignment: .top, spacing: 20) {
                            VStack(spacing: cardSpacing) {
                                cellVisualizerBox(isWide: true)
                                statsBox(isWide: true)
                            }
                            VStack(spacing: cardSpacing) {
                                explanationBox(isWide: true)
                                misconceptionBox(isWide: true)
                            }
                        }
                    } else {
                        VStack(spacing: cardSpacing) {
                            cellVisualizerBox(isWide: false)
                            statsBox(isWide: false)
                            explanationBox(isWide: false)
                            misconceptionBox(isWide: false)
                        }
                    }
                }
                .padding(.horizontal, contentPadding)
                .padding(.bottom, isWide ? 40 : 90)
                .frame(maxWidth: 1200)
                .frame(maxWidth: .infinity)
            }
        }
        .navigationTitle("Cellular Architecture")
#if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
#endif
        .sensoryFeedback(.selection, trigger: selectedCard)
    }
    
    // MARK: - View Components
    
    @ViewBuilder
    private func cellVisualizerBox(isWide: Bool) -> some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 24, style: .continuous).fill(.ultraThinMaterial)
            RadialGradient(colors: [currentCell.baseColor.opacity(0.15), .clear], center: .center, startRadius: 20, endRadius: isWide ? 300 : 200)
            
            CellVisualizer(cellType: selectedCard, gradientColors: currentCell.gradientColors, isWide: isWide)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .clipped()
            
            DiagramKeyHUD(title: "Anatomy", parts: currentCell.parts, accentColor: currentCell.baseColor)
                .padding(isWide ? 20 : 16)
        }
        .frame(height: isWide ? 400 : 300)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous).stroke(currentCell.baseColor.opacity(0.25), lineWidth: 1.5))
        .shadow(color: currentCell.baseColor.opacity(0.1), radius: 20, x: 0, y: 8)
    }
    
    private func statsBox(isWide: Bool) -> some View {
        InfoCard(baseColor: currentCell.baseColor, isWide: isWide) {
            VStack(spacing: isWide ? 16 : 12) {
                InfoRow(title: "Typical Size", value: currentCell.sizeRange)
                InfoRow(title: "DNA Storage", value: currentCell.dnaStructure)
                InfoRow(title: "Evolutionary Age", value: currentCell.age)
            }
        }
    }
    
    private func explanationBox(isWide: Bool) -> some View {
        VStack(spacing: isWide ? 16 : 14) {
            InfoCard(title: "The Science", icon: "microbe.fill", baseColor: currentCell.baseColor, isWide: isWide) {
                Text(currentCell.overview)
                    .font(.system(size: isWide ? 16 : 15, weight: .regular, design: .rounded))
                    .lineSpacing(6)
                    .foregroundStyle(.primary.opacity(0.9))
                    .fixedSize(horizontal: false, vertical: true)
            }
            InfoCard(title: "The Simple Explanation", icon: "lightbulb.fill", baseColor: currentCell.baseColor, isWide: isWide) {
                Text(currentCell.analogy)
                    .font(.system(size: isWide ? 16 : 15, weight: .medium, design: .rounded))
                    .lineSpacing(6)
                    .foregroundStyle(.primary.opacity(0.95))
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
    
    private func misconceptionBox(isWide: Bool) -> some View {
        VStack(spacing: isWide ? 16 : 14) {
            InfoCard(title: "Inner Workings", icon: "gearshape.2.fill", baseColor: currentCell.baseColor, isWide: isWide) {
                Text(currentCell.mechanics)
                    .font(.system(size: isWide ? 16 : 15, weight: .regular, design: .rounded))
                    .lineSpacing(6)
                    .foregroundStyle(.primary.opacity(0.9))
                    .fixedSize(horizontal: false, vertical: true)
            }
            InfoCard(title: "Clearing Up Confusion", icon: "exclamationmark.triangle.fill", baseColor: currentCell.baseColor, isWide: isWide) {
                Text(currentCell.misconception)
                    .font(.system(size: isWide ? 16 : 15, weight: .regular, design: .rounded))
                    .lineSpacing(6)
                    .foregroundStyle(.primary.opacity(0.9))
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

// MARK: - Reusable UI Components

private struct CellTabButton: View {
    let cell: InteractiveCellsView.CellType
    let isSelected: Bool
    let isWide: Bool
    let activeColor: Color
    var namespace: Namespace.ID
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(cell.tabName)
                .font(.system(isWide ? .subheadline : .caption, design: .rounded, weight: .bold))
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .padding(.vertical, isWide ? 12 : 10)
                .frame(maxWidth: .infinity)
                .foregroundColor(isSelected ? .white : .secondary)
                .background(
                    ZStack {
                        if isSelected {
                            activeColor
                                .clipShape(Capsule())
                                .matchedGeometryEffect(id: "CellPill", in: namespace)
                        } else {
                            Capsule().fill(.ultraThinMaterial)
                        }
                    }
                )
                .overlay(Capsule().stroke(isSelected ? .clear : .secondary.opacity(0.18), lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}

fileprivate struct InfoRow: View {
    let title: String
    let value: String
    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title).font(.system(.caption, design: .rounded, weight: .semibold)).foregroundStyle(.secondary)
            Spacer()
            Text(value).font(.system(.subheadline, design: .rounded, weight: .heavy)).foregroundStyle(.primary).fixedSize(horizontal: false, vertical: true)
        }
    }
}

fileprivate struct InfoCard<Content: View>: View {
    var title: String? = nil
    var icon: String? = nil
    var baseColor: Color
    var isWide: Bool
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        VStack(alignment: .leading, spacing: isWide ? 14 : 12) {
            if let title = title, let icon = icon {
                HStack(spacing: 10) {
                    Image(systemName: icon).font(.headline.weight(.bold)).foregroundStyle(baseColor).shadow(color: baseColor.opacity(0.4), radius: 3, y: 1)
                    Text(title).font(.headline.weight(.heavy)).foregroundStyle(.primary).fixedSize(horizontal: false, vertical: true)
                }
                Divider().opacity(0.4)
            }
            content().frame(maxWidth: .infinity, alignment: .topLeading)
        }
        .padding(isWide ? 24 : 20)
        .background(
            ZStack {
                Rectangle().fill(.regularMaterial)
                LinearGradient(colors: [baseColor.opacity(0.06), .clear], startPoint: .topLeading, endPoint: .bottomTrailing)
            }
        )
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(baseColor.opacity(0.2), lineWidth: 1))
        .shadow(color: baseColor.opacity(0.06), radius: 8, x: 0, y: 3)
    }
}

fileprivate struct DiagramKeyHUD: View {
    let title: String
    let parts: [InteractiveCellsView.CellComponent]
    let accentColor: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.system(size: 10, weight: .heavy, design: .rounded)).textCase(.uppercase).foregroundColor(.secondary)
            
            ForEach(parts, id: \.self) { part in
                HStack(alignment: .center, spacing: 8) {
                    Circle().fill(part.color).frame(width: 8, height: 8).shadow(color: part.color.opacity(0.8), radius: 3)
                    Text(part.name)
                        .font(.system(.subheadline, design: .rounded, weight: .heavy))
                        .foregroundColor(.primary)
                    Text("—")
                        .foregroundColor(.secondary)
                    Text(part.function)
                        .font(.system(.caption, design: .rounded, weight: .bold))
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .padding(16)
        .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(.ultraThinMaterial))
        .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(.secondary.opacity(0.18), lineWidth: 1))
        .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 4)
    }
}

// MARK: - Advanced 3D Interaction Stage

private struct CellVisualizer: View {
    let cellType: InteractiveCellsView.CellType
    let gradientColors: [Color]
    let isWide: Bool
    
    var body: some View {
        ZStack {
            if cellType == .prokaryote {
                ProkaryoteAnimation(colors: gradientColors, isWide: isWide)
            } else {
                EukaryoteAnimation(colors: gradientColors, isWide: isWide)
            }
        }
    }
}

// 1. Prokaryote: Capsule with Nucleoid and Flagellum
private struct ProkaryoteAnimation: View {
    let colors: [Color]
    let isWide: Bool
    @State private var flagellumPhase = 0.0
    @State private var hoverOffset: CGFloat = 0.0
    
    var body: some View {
        GeometryReader { geo in
            let w = isWide ? 220.0 : 160.0
            let h = isWide ? 100.0 : 70.0
            
            ZStack {
                // Flagellum (Tail)
                FlagellumWave(phase: flagellumPhase)
                    .stroke(colors.first!.opacity(0.7), style: StrokeStyle(lineWidth: isWide ? 6 : 4, lineCap: .round))
                    .frame(width: isWide ? 140 : 100, height: isWide ? 40 : 30)
                    .offset(x: isWide ? -140 : -100)
                    .shadow(color: colors.first!.opacity(0.5), radius: 4)
                
                // Capsule Body (Cell Wall / Membrane)
                Capsule()
                    .fill(LinearGradient(colors: colors, startPoint: .leading, endPoint: .trailing).opacity(0.6))
                    .frame(width: w, height: h)
                    .overlay(Capsule().stroke(.white.opacity(0.6), lineWidth: 2))
                    .shadow(color: colors.first!.opacity(0.5), radius: 15, x: 0, y: 5)
                
                // Nucleoid (Tangled DNA)
                TangledDNA()
                    .stroke(.purple, style: StrokeStyle(lineWidth: 2, lineCap: .round))
                    .frame(width: w * 0.4, height: h * 0.6)
                    .shadow(color: .purple.opacity(0.8), radius: 4)
                
                // Ribosomes (Little dots)
                ForEach(0..<6) { i in
                    Circle()
                        .fill(.white.opacity(0.8))
                        .frame(width: 4, height: 4)
                        .offset(x: CGFloat.random(in: -w/3...w/3), y: CGFloat.random(in: -h/3...h/3))
                }
            }
            .position(x: geo.size.width / 2 + (isWide ? 40 : 30), y: geo.size.height / 2) // Offset right to account for tail
            .offset(y: hoverOffset)
            .rotationEffect(.degrees(hoverOffset / 2))
        }
        .onAppear {
            withAnimation(.linear(duration: 0.6).repeatForever(autoreverses: false)) {
                flagellumPhase = .pi * 2
            }
            withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
                hoverOffset = 8.0
            }
        }
    }
}

// 2. Eukaryote: Complex Circular Cell with Nucleus & Organelles
private struct EukaryoteAnimation: View {
    let colors: [Color]
    let isWide: Bool
    @State private var pulse = false
    @State private var rotation = 0.0
    
    var body: some View {
        GeometryReader { geo in
            let diameter = isWide ? 220.0 : 160.0
            
            ZStack {
                // Plasma Membrane & Cytoplasm
                Circle()
                    .fill(LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing).opacity(0.3))
                    .frame(width: diameter)
                    .overlay(Circle().stroke(colors.first!.opacity(0.8), lineWidth: 3))
                    .shadow(color: colors.first!.opacity(0.4), radius: 20)
                
                // Nucleus (Secure DNA Vault)
                ZStack {
                    Circle()
                        .fill(RadialGradient(colors: [.blue.opacity(0.8), .indigo], center: .center, startRadius: 0, endRadius: diameter * 0.2))
                        .frame(width: diameter * 0.4)
                        .overlay(Circle().stroke(.white.opacity(0.6), lineWidth: 1.5))
                        .shadow(color: .blue.opacity(0.8), radius: 8)
                        .scaleEffect(pulse ? 1.05 : 0.98)
                    
                    // Nucleolus
                    Circle()
                        .fill(.white.opacity(0.8))
                        .frame(width: diameter * 0.12)
                }
                
                // Mitochondria (Powerhouses)
                Group {
                    Mitochondrion()
                        .fill(.orange)
                        .frame(width: diameter * 0.2, height: diameter * 0.1)
                        .rotationEffect(.degrees(45))
                        .offset(x: diameter * 0.25, y: -diameter * 0.2)
                        .shadow(color: .orange.opacity(0.6), radius: 4)
                    
                    Mitochondrion()
                        .fill(.orange)
                        .frame(width: diameter * 0.2, height: diameter * 0.1)
                        .rotationEffect(.degrees(-30))
                        .offset(x: -diameter * 0.3, y: diameter * 0.15)
                        .shadow(color: .orange.opacity(0.6), radius: 4)
                }
                
                // Floating vesicles
                ForEach(0..<4) { i in
                    Circle()
                        .fill(.cyan.opacity(0.6))
                        .frame(width: 8, height: 8)
                        .offset(x: diameter * 0.3 * cos(rotation + Double(i)), y: diameter * 0.3 * sin(rotation + Double(i)))
                }
            }
            .position(x: geo.size.width / 2, y: geo.size.height / 2)
            .rotation3DEffect(.degrees(pulse ? 5 : -5), axis: (x: 1, y: 1, z: 0))
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 2.5).repeatForever(autoreverses: true)) {
                pulse = true
            }
            withAnimation(.linear(duration: 20).repeatForever(autoreverses: false)) {
                rotation = .pi * 2
            }
        }
    }
}

// MARK: - Custom Biological Shapes

fileprivate struct FlagellumWave: Shape {
    var phase: Double
    var animatableData: Double {
        get { phase }
        set { phase = newValue }
    }
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let width = rect.width
        let midY = rect.height / 2
        let amplitude = rect.height / 2
        
        path.move(to: CGPoint(x: width, y: midY)) // Attach to cell
        for x in stride(from: width, through: 0, by: -2) {
            let relativeX = (width - x) / width
            // Increasing amplitude towards the tail end
            let dynamicAmplitude = amplitude * relativeX
            let y = midY + sin((relativeX * .pi * 3) - phase) * dynamicAmplitude
            path.addLine(to: CGPoint(x: x, y: y))
        }
        return path
    }
}

fileprivate struct TangledDNA: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        // Create a pseudo-random looking scribble bounded by the rect
        path.move(to: CGPoint(x: rect.width * 0.2, y: rect.height * 0.5))
        path.addCurve(to: CGPoint(x: rect.width * 0.8, y: rect.height * 0.2), control1: CGPoint(x: rect.width * 0.4, y: rect.height * 0.1), control2: CGPoint(x: rect.width * 0.6, y: rect.height * 0.9))
        path.addCurve(to: CGPoint(x: rect.width * 0.3, y: rect.height * 0.8), control1: CGPoint(x: rect.width * 0.9, y: rect.height * 0.5), control2: CGPoint(x: rect.width * 0.1, y: rect.height * 0.9))
        path.addCurve(to: CGPoint(x: rect.width * 0.2, y: rect.height * 0.5), control1: CGPoint(x: rect.width * 0.5, y: rect.height * 0.7), control2: CGPoint(x: rect.width * 0.1, y: rect.height * 0.3))
        return path
    }
}

fileprivate struct Mitochondrion: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        // Bean shape
        path.addRoundedRect(in: rect, cornerSize: CGSize(width: rect.height/2, height: rect.height/2))
        return path
    }
}

#Preview {
    NavigationStack {
        InteractiveCellsView()
            .preferredColorScheme(.dark)
    }
}
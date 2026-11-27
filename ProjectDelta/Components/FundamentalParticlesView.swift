//
//  FundamentalParticlesView.swift
//  ProjectDelta
//

import SwiftUI

struct FundamentalParticlesView: View {
    @State private var selectedParticle: FundamentalParticle = .upQuark
    @State private var selectedFamilyFilter: ParticleFamily? = nil
    @Namespace private var animation
    
    enum ParticleFamily: String, CaseIterable, Identifiable {
        case quark = "Quarks"
        case lepton = "Leptons"
        case gaugeBoson = "Force Carriers"
        case scalarBoson = "Higgs"
        
        var id: String { rawValue }
        
        var color: Color {
            switch self {
            case .quark: return .purple
            case .lepton: return .mint
            case .gaugeBoson: return .orange
            case .scalarBoson: return .yellow
            }
        }
        
        var gradient: [Color] {
            switch self {
            case .quark: return [.purple, .pink]
            case .lepton: return [.mint, .teal]
            case .gaugeBoson: return [.orange, .red]
            case .scalarBoson: return [.yellow, .orange]
            }
        }
        
        var spinType: String {
            switch self {
            case .quark, .lepton: return "Fermion (Matter)"
            case .gaugeBoson: return "Gauge Boson (Force)"
            case .scalarBoson: return "Scalar Boson (Field)"
            }
        }
    }
    
    enum FundamentalParticle: String, CaseIterable, Identifiable {
        // Quarks (Up-type & Down-type)
        case upQuark, charmQuark, topQuark
        case downQuark, strangeQuark, bottomQuark
        // Leptons (Charged & Neutrinos)
        case electron, muon, tau
        case electronNeutrino, muonNeutrino, tauNeutrino
        // Gauge Bosons
        case gluon, photon, zBoson, wBoson
        // Scalar Boson
        case higgsBoson
        
        var id: String { rawValue }
        
        var symbol: String {
            switch self {
            case .upQuark: return "u"
            case .charmQuark: return "c"
            case .topQuark: return "t"
            case .downQuark: return "d"
            case .strangeQuark: return "s"
            case .bottomQuark: return "b"
            case .electron: return "e⁻"
            case .muon: return "μ⁻"
            case .tau: return "τ⁻"
            case .electronNeutrino: return "νₑ"
            case .muonNeutrino: return "ν_μ"
            case .tauNeutrino: return "ν_τ"
            case .gluon: return "g"
            case .photon: return "γ"
            case .zBoson: return "Z⁰"
            case .wBoson: return "W±"
            case .higgsBoson: return "H⁰"
            }
        }
        
        var displayName: String {
            switch self {
            case .upQuark: return "Up Quark"
            case .charmQuark: return "Charm Quark"
            case .topQuark: return "Top Quark"
            case .downQuark: return "Down Quark"
            case .strangeQuark: return "Strange Quark"
            case .bottomQuark: return "Bottom Quark"
            case .electron: return "Electron"
            case .muon: return "Muon"
            case .tau: return "Tau"
            case .electronNeutrino: return "Electron Neutrino"
            case .muonNeutrino: return "Muon Neutrino"
            case .tauNeutrino: return "Tau Neutrino"
            case .gluon: return "Gluon"
            case .photon: return "Photon"
            case .zBoson: return "Z Boson"
            case .wBoson: return "W Boson"
            case .higgsBoson: return "Higgs Boson"
            }
        }
        
        var shortLabel: String {
            switch self {
            case .upQuark: return "Up"
            case .charmQuark: return "Charm"
            case .topQuark: return "Top"
            case .downQuark: return "Down"
            case .strangeQuark: return "Strange"
            case .bottomQuark: return "Bottom"
            case .electron: return "Electron"
            case .muon: return "Muon"
            case .tau: return "Tau"
            case .electronNeutrino: return "e-Neutrino"
            case .muonNeutrino: return "μ-Neutrino"
            case .tauNeutrino: return "τ-Neutrino"
            case .gluon: return "Gluon"
            case .photon: return "Photon"
            case .zBoson: return "Z Boson"
            case .wBoson: return "W Boson"
            case .higgsBoson: return "Higgs"
            }
        }
        
        var family: ParticleFamily {
            switch self {
            case .upQuark, .charmQuark, .topQuark, .downQuark, .strangeQuark, .bottomQuark:
                return .quark
            case .electron, .muon, .tau, .electronNeutrino, .muonNeutrino, .tauNeutrino:
                return .lepton
            case .gluon, .photon, .zBoson, .wBoson:
                return .gaugeBoson
            case .higgsBoson:
                return .scalarBoson
            }
        }
        
        var generation: String {
            switch self {
            case .upQuark, .downQuark, .electron, .electronNeutrino: return "1st Generation (Stable Matter)"
            case .charmQuark, .strangeQuark, .muon, .muonNeutrino: return "2nd Generation (Unstable)"
            case .topQuark, .bottomQuark, .tau, .tauNeutrino: return "3rd Generation (Heavy & Unstable)"
            case .gluon, .photon, .zBoson, .wBoson: return "Force Mediator"
            case .higgsBoson: return "Scalar Field Excitation"
            }
        }
        
        var details: ParticleInfo {
            switch self {
            case .upQuark:
                return ParticleInfo(
                    mass: "~2.2 MeV/c²", charge: "+⅔ e", spin: "½", forces: "Strong, EM, Weak, Gravity",
                    science: "The lightest of all quarks. Two Up quarks combine with one Down quark to form a proton, while one Up quark and two Down quarks form a neutron. Together, they build the nuclei of every atom in the universe.",
                    analogy: "If ordinary matter were a LEGO set, the Up quark is one of the two basic 2×2 bricks used to construct almost everything you can see and touch.",
                    misconception: "You can never isolate a single Up quark on its own. Because of 'color confinement,' pulling two quarks apart requires so much energy that the universe simply converts that energy into brand-new quark pairs."
                )
            case .downQuark:
                return ParticleInfo(
                    mass: "~4.7 MeV/c²", charge: "-⅓ e", spin: "½", forces: "Strong, EM, Weak, Gravity",
                    science: "The second-lightest quark and partner to the Up quark. Its slightly higher mass compared to the Up quark is the exact reason free neutrons decay into protons rather than protons decaying into neutrons.",
                    analogy: "Think of the Down quark as the counterweight to the Up quark. Its slight extra heaviness is what keeps hydrogen atoms stable and prevents the universe from collapsing into a soup of neutrons.",
                    misconception: "The names 'Up' and 'Down' have nothing to do with physical direction in space—they are just whimsical labels physicists invented to distinguish the two partners in the first generation."
                )
            case .charmQuark:
                return ParticleInfo(
                    mass: "~1.27 GeV/c²", charge: "+⅔ e", spin: "½", forces: "Strong, EM, Weak, Gravity",
                    science: "A heavier, unstable 2nd-generation twin of the Up quark. Predicted mathematically before it was ever seen, its 1974 discovery (the 'November Revolution') cemented the quark model of physics.",
                    analogy: "Imagine an exact copy of an Up quark that weighs as much as an entire proton all by itself—and falls apart in a trillionth of a second.",
                    misconception: "Charm quarks don't sit around in everyday objects. They are only forged in violent, high-energy environments like particle colliders or cosmic ray impacts."
                )
            case .strangeQuark:
                return ParticleInfo(
                    mass: "~96 MeV/c²", charge: "-⅓ e", spin: "½", forces: "Strong, EM, Weak, Gravity",
                    science: "The 2nd-generation cousin of the Down quark. It earned its name because particles containing it lived unexpectedly long before decaying via the weak nuclear force.",
                    analogy: "It behaves like a heavy Down quark that refuses to decay through the fast strong force, forcing it to take the slower weak-force exit ramp.",
                    misconception: "Astrophysicists hypothesize that under the crushing pressures at the core of neutron stars, ordinary quarks might transform into a dense soup of 'strange matter.'"
                )
            case .topQuark:
                return ParticleInfo(
                    mass: "~173 GeV/c²", charge: "+⅔ e", spin: "½", forces: "Strong, EM, Weak, Gravity",
                    science: "The heaviest known fundamental particle in the universe. It is so absurdly massive that it decays in roughly 5 × 10⁻²⁵ seconds—faster than the strong force can even bind it to another quark.",
                    analogy: "Even though it is a single, point-like fundamental particle with no internal parts, one Top quark weighs roughly as much as an entire gold atom (which has 197 protons and neutrons).",
                    misconception: "Because it decays before forming composite particles, the Top quark is the only quark physicists can study 'naked' before the strong force hides it inside a hadron."
                )
            case .bottomQuark:
                return ParticleInfo(
                    mass: "~4.18 GeV/c²", charge: "-⅓ e", spin: "½", forces: "Strong, EM, Weak, Gravity",
                    science: "The 3rd-generation heavy cousin of the Down quark, weighing more than four times as much as a proton. Studying how Bottom quarks decay helps physicists investigate why the universe has more matter than antimatter.",
                    analogy: "Think of it as the heavy anchor of the third generation—far heavier than everyday quarks, yet still ~40 times lighter than its Top quark partner.",
                    misconception: "It is also known as the 'Beauty' quark—early physicists paired 'Truth and Beauty' before 'Top and Bottom' became the standard names."
                )
            case .electron:
                return ParticleInfo(
                    mass: "0.511 MeV/c²", charge: "-1 e", spin: "½", forces: "EM, Weak, Gravity",
                    science: "The lightest electrically charged fundamental particle. Because it does not feel the strong nuclear force, it stays outside the atomic nucleus, forming the quantum probability clouds that drive all chemistry and electricity.",
                    analogy: "If quarks are the heavy concrete foundation of a building, electrons are the exterior walls and wiring that determine how buildings connect to one another.",
                    misconception: "Unlike protons and neutrons, electrons are not made of quarks. As far as every experiment can measure, an electron is a true, indivisible point particle."
                )
            case .muon:
                return ParticleInfo(
                    mass: "105.7 MeV/c²", charge: "-1 e", spin: "½", forces: "EM, Weak, Gravity",
                    science: "An exact, heavier 2nd-generation replica of the electron—about 207 times more massive. Muons are constantly created when cosmic rays smash into Earth's upper atmosphere and rain right through your body every second.",
                    analogy: "When the muon was discovered in 1936, physicist I.I. Rabi famously asked, 'Who ordered that?' It acts just like an electron, only much heavier and unstable (decaying in 2.2 microseconds).",
                    misconception: "Because muons travel near the speed of light, Einstein's time dilation stretches their 2.2-microsecond lifespan long enough for them to reach Earth's surface—and even penetrate deep into Egyptian pyramids for imaging."
                )
            case .tau:
                return ParticleInfo(
                    mass: "1.777 GeV/c²", charge: "-1 e", spin: "½", forces: "EM, Weak, Gravity",
                    science: "The heaviest of the charged leptons, weighing nearly 3,500 times more than an electron and almost twice as much as a proton. It decays in less than a trillionth of a second.",
                    analogy: "It is the ultra-heavyweight champion of the electron family—so massive that it is the only lepton heavy enough to decay into composite quark particles (hadrons).",
                    misconception: "Despite being heavier than a proton, the Tau is still a fundamental point particle with no internal quark structure."
                )
            case .electronNeutrino:
                return ParticleInfo(
                    mass: "< 0.8 eV/c²", charge: "0", spin: "½", forces: "Weak, Gravity",
                    science: "An almost massless, electrically neutral ghost particle produced in staggering numbers by nuclear fusion inside the Sun and radioactive beta decay. About 65 billion solar neutrinos pass through every square centimeter of your body each second.",
                    analogy: "To a neutrino, the entire solid planet Earth looks almost as empty as deep space. A neutrino could fly through a light-year of solid lead without hitting a single atom.",
                    misconception: "For decades, physicists thought neutrinos had zero mass. Discovering that they actually have a tiny, non-zero mass proved that the Standard Model is still incomplete."
                )
            case .muonNeutrino:
                return ParticleInfo(
                    mass: "< 0.17 MeV/c²", charge: "0", spin: "½", forces: "Weak, Gravity",
                    science: "The neutral partner of the Muon, produced whenever muons are created or decay. Like all neutrinos, it interacts only via the weak nuclear force and gravity.",
                    analogy: "Neutrinos are quantum shapeshifters: a neutrino born as a Muon Neutrino can spontaneously morph into an Electron or Tau Neutrino as it travels through space.",
                    misconception: "This shapeshifting behavior (neutrino oscillation) is only possible if neutrinos have mass and experience the passage of time."
                )
            case .tauNeutrino:
                return ParticleInfo(
                    mass: "< 18.2 MeV/c²", charge: "0", spin: "½", forces: "Weak, Gravity",
                    science: "The 3rd-generation neutral partner to the Tau lepton, directly detected for the first time at Fermilab in the year 2000—making it the final fermion of the Standard Model to be observed.",
                    analogy: "Because it barely interacts with anything and its Tau partner is so rare, spotting a Tau Neutrino is like catching a single invisible raindrop in a hurricane.",
                    misconception: "Although its upper mass limit in lab measurements is listed in MeV, cosmological observations show that all three neutrino masses combined are well under 1 eV."
                )
            case .gluon:
                return ParticleInfo(
                    mass: "0 (Massless)", charge: "0 (Color Charged)", spin: "1", forces: "Strong Nuclear",
                    science: "The massless messenger particle of the Strong Nuclear Force. Gluons bind quarks together into protons and neutrons, and indirectly hold atomic nuclei together.",
                    analogy: "Unlike photons, gluons carry the very force charge ('color charge') they transmit—meaning gluons stick to other gluons like microscopic glueballs.",
                    misconception: "Even though gluons themselves are completely massless, the sheer binding energy of the gluon field surging inside protons and neutrons accounts for ~99% of the mass of everyday matter."
                )
            case .photon:
                return ParticleInfo(
                    mass: "0 (Massless)", charge: "0", spin: "1", forces: "Electromagnetism",
                    science: "The fundamental quantum packet of electromagnetic radiation—including radio waves, visible light, X-rays, and gamma rays. Because it has zero rest mass, it always travels at the universal speed limit, c.",
                    analogy: "Photons are both the light you see with your eyes and the invisible 'messengers' that charged particles exchange when they attract or repel each other.",
                    misconception: "Photons have zero mass, yet they still carry real momentum and energy. That is why solar sails can be pushed through space by pure sunlight."
                )
            case .zBoson:
                return ParticleInfo(
                    mass: "91.2 GeV/c²", charge: "0", spin: "1", forces: "Weak Nuclear",
                    science: "The electrically neutral force carrier of the Weak Nuclear Force. It mediates 'neutral current' interactions, allowing particles like neutrinos to scatter off electrons without changing their identity.",
                    analogy: "If the photon is a weightless paper airplane that can fly forever, the Z boson is a 97-proton-heavy bowling ball—it takes huge energy to toss and drops almost immediately.",
                    misconception: "The Z boson's enormous mass is the exact reason the weak force only operates across distances smaller than a single proton."
                )
            case .wBoson:
                return ParticleInfo(
                    mass: "80.4 GeV/c²", charge: "+1 or -1 e", spin: "1", forces: "Weak Nuclear",
                    science: "The electrically charged (W⁺ and W⁻) carriers of the Weak Nuclear Force. They are the only force carriers capable of changing a quark's flavor—turning a neutron into a proton during beta decay or powering nuclear fusion in the Sun.",
                    analogy: "The W boson is nature's alchemist: by carrying away electric charge, it transforms one type of fundamental particle into an entirely different one.",
                    misconception: "Without W bosons enabling protons to turn into neutrons inside the Sun's core, stellar fusion could not ignite and the Sun would not shine."
                )
            case .higgsBoson:
                return ParticleInfo(
                    mass: "125.1 GeV/c²", charge: "0", spin: "0", forces: "Higgs Field",
                    science: "The only known elementary scalar boson (Spin 0). Discovered at CERN's Large Hadron Collider in 2012, it is a quantum ripple in the invisible Higgs Field that permeates all of space.",
                    analogy: "Imagine walking through a crowded room: a photon breezes straight through (massless), while a Top quark gets mobbed by everyone (massive). The Higgs Boson is a localized ripple in that crowd.",
                    misconception: "The Higgs field does NOT give you most of your body weight! It gives fundamental particles (like quarks and electrons) their intrinsic mass, but ~99% of an atom's mass still comes from strong-force gluon energy."
                )
            }
        }
    }
    
    struct ParticleInfo {
        let mass: String
        let charge: String
        let spin: String
        let forces: String
        let science: String
        let analogy: String
        let misconception: String
    }
    
    // Grid groupings matching the classic Standard Model layout
    private let quarkRows: [[FundamentalParticle]] = [
        [.upQuark, .charmQuark, .topQuark],
        [.downQuark, .strangeQuark, .bottomQuark]
    ]
    
    private let leptonRows: [[FundamentalParticle]] = [
        [.electron, .muon, .tau],
        [.electronNeutrino, .muonNeutrino, .tauNeutrino]
    ]
    
    private let gaugeBosons: [FundamentalParticle] = [.gluon, .photon, .zBoson, .wBoson]
    
    var body: some View {
        GeometryReader { geo in
            let isWide = geo.size.width > 850
            let contentPadding: CGFloat = isWide ? 36 : 18
            let cardSpacing: CGFloat = isWide ? 20 : 16
            
            #if os(macOS)
            let topClearance: CGFloat = 32
            #else
            let topClearance: CGFloat = isWide ? 24 : 12
            #endif
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: isWide ? 24 : 18) {
                    
                    // Header
                    VStack(spacing: 6) {
                        Image(systemName: "sparkles.rectangle.stack.fill")
                            .font(.system(size: isWide ? 46 : 38, weight: .light))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: selectedParticle.family.gradient,
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .shadow(color: selectedParticle.family.color.opacity(0.6), radius: 10, y: 4)
                            .symbolEffect(.bounce, value: selectedParticle)
                        
                        Text("Standard Model")
                            .font(.system(size: isWide ? 36 : 28, weight: .heavy, design: .rounded))
                            .tracking(1.1)
                            .foregroundStyle(
                                LinearGradient(
                                    colors: selectedParticle.family.gradient,
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        
                        Text("Tap any of the 17 fundamental particles to inspect its properties")
                            .font(.system(isWide ? .subheadline : .caption, design: .rounded, weight: .semibold))
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(.top, topClearance)
                    
                    // Family Highlight Filter Pills
                    familyFilterBar(isWide: isWide)
                    
                    // Interactive Standard Model Table
                    standardModelGrid(isWide: isWide)
                    
                    // Adaptive Detail Area
                    if isWide {
                        HStack(alignment: .top, spacing: 24) {
                            VStack(spacing: cardSpacing) {
                                visualizerCard(isWide: true)
                                metricsCard(isWide: true)
                            }
                            VStack(spacing: cardSpacing) {
                                scienceCard(isWide: true)
                                analogyCard(isWide: true)
                                misconceptionCard(isWide: true)
                            }
                        }
                    } else {
                        VStack(spacing: cardSpacing) {
                            visualizerCard(isWide: false)
                            metricsCard(isWide: false)
                            scienceCard(isWide: false)
                            analogyCard(isWide: false)
                            misconceptionCard(isWide: false)
                        }
                    }
                }
                .padding(.horizontal, contentPadding)
                .padding(.bottom, isWide ? 60 : 120)
                .frame(maxWidth: 1250)
                .frame(maxWidth: .infinity)
            }
        }
        .navigationTitle("Fundamental Particles")
#if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
#endif
        .sensoryFeedback(.selection, trigger: selectedParticle)
        .sensoryFeedback(.selection, trigger: selectedFamilyFilter)
    }
    
    // MARK: - Filter Bar
    
    @ViewBuilder
    private func familyFilterBar(isWide: Bool) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                FamilyFilterPill(
                    title: "All (17)",
                    color: .blue,
                    isSelected: selectedFamilyFilter == nil
                ) {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                        selectedFamilyFilter = nil
                    }
                }
                
                ForEach(ParticleFamily.allCases) { family in
                    FamilyFilterPill(
                        title: family.rawValue,
                        color: family.color,
                        isSelected: selectedFamilyFilter == family
                    ) {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                            selectedFamilyFilter = (selectedFamilyFilter == family) ? nil : family
                            if let active = selectedFamilyFilter, selectedParticle.family != active {
                                if let first = FundamentalParticle.allCases.first(where: { $0.family == active }) {
                                    selectedParticle = first
                                }
                            }
                        }
                    }
                }
            }
            .padding(.vertical, 2)
        }
    }
    
    // MARK: - Standard Model Matrix
    
    @ViewBuilder
    private func standardModelGrid(isWide: Bool) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("INTERACTIVE PARTICLE MATRIX")
                    .font(.system(.caption2, design: .rounded, weight: .heavy))
                    .foregroundStyle(.secondary)
                Spacer()
                Text("I • II • III = Generations")
                    .font(.system(.caption2, design: .rounded, weight: .bold))
                    .foregroundStyle(.secondary)
            }
            
            HStack(alignment: .top, spacing: isWide ? 14 : 8) {
                // Left Block: Fermions (Quarks + Leptons in 3 Generations)
                VStack(spacing: isWide ? 10 : 6) {
                    // Quarks
                    ForEach(0..<quarkRows.count, id: \.self) { rowIndex in
                        HStack(spacing: isWide ? 10 : 6) {
                            ForEach(quarkRows[rowIndex]) { particle in
                                ParticleTileButton(
                                    particle: particle,
                                    isSelected: selectedParticle == particle,
                                    isDimmed: selectedFamilyFilter != nil && selectedFamilyFilter != particle.family,
                                    isWide: isWide
                                ) {
                                    withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                                        selectedParticle = particle
                                    }
                                }
                            }
                        }
                    }
                    
                    // Leptons
                    ForEach(0..<leptonRows.count, id: \.self) { rowIndex in
                        HStack(spacing: isWide ? 10 : 6) {
                            ForEach(leptonRows[rowIndex]) { particle in
                                ParticleTileButton(
                                    particle: particle,
                                    isSelected: selectedParticle == particle,
                                    isDimmed: selectedFamilyFilter != nil && selectedFamilyFilter != particle.family,
                                    isWide: isWide
                                ) {
                                    withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                                        selectedParticle = particle
                                    }
                                }
                            }
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                
                // Middle Column: Gauge Bosons (Force Carriers)
                VStack(spacing: isWide ? 10 : 6) {
                    ForEach(gaugeBosons) { particle in
                        ParticleTileButton(
                            particle: particle,
                            isSelected: selectedParticle == particle,
                            isDimmed: selectedFamilyFilter != nil && selectedFamilyFilter != particle.family,
                            isWide: isWide
                        ) {
                            withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                                selectedParticle = particle
                            }
                        }
                    }
                }
                .frame(width: isWide ? 110 : 68)
                
                // Right Column: Scalar Boson (Higgs)
                VStack(spacing: isWide ? 10 : 6) {
                    ParticleTileButton(
                        particle: .higgsBoson,
                        isSelected: selectedParticle == .higgsBoson,
                        isDimmed: selectedFamilyFilter != nil && selectedFamilyFilter != .scalarBoson,
                        isWide: isWide
                    ) {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                            selectedParticle = .higgsBoson
                        }
                    }
                    Spacer(minLength: 0)
                }
                .frame(width: isWide ? 110 : 68)
            }
        }
        .padding(isWide ? 20 : 12)
        .background(RoundedRectangle(cornerRadius: 24, style: .continuous).fill(.ultraThinMaterial))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(selectedParticle.family.color.opacity(0.25), lineWidth: 1.2)
        )
    }
    
    // MARK: - Detail Cards
    
    @ViewBuilder
    private func visualizerCard(isWide: Bool) -> some View {
        let color = selectedParticle.family.color
        let info = selectedParticle.details
        
        VStack(spacing: 0) {
            ParticleStageVisualizer(particle: selectedParticle, isWide: isWide)
                .frame(height: isWide ? 240 : 200)
                .frame(maxWidth: .infinity)
                .clipped()
            
            // Docked HUD strictly below animation (prevents iOS overlap)
            VStack(alignment: .leading, spacing: 6) {
                Text("\(selectedParticle.displayName) • \(selectedParticle.family.spinType)")
                    .font(.system(.caption, design: .rounded, weight: .heavy))
                    .foregroundStyle(color)
                    .fixedSize(horizontal: false, vertical: true)
                
                Text("\(selectedParticle.generation)  |  Charge: \(info.charge)  |  Spin: \(info.spin)")
                    .font(.system(.caption2, design: .rounded, weight: .bold))
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(14)
            .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(.regularMaterial))
            .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(.secondary.opacity(0.18), lineWidth: 1))
            .padding([.horizontal, .bottom], 16)
        }
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 24, style: .continuous).fill(.ultraThinMaterial)
                RadialGradient(colors: [color.opacity(0.16), .clear], center: .top, startRadius: 10, endRadius: 220)
            }
        )
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous).stroke(color.opacity(0.3), lineWidth: 1.5))
        .shadow(color: color.opacity(0.1), radius: 14, x: 0, y: 6)
    }
    
    @ViewBuilder
    private func metricsCard(isWide: Bool) -> some View {
        let info = selectedParticle.details
        FPDetailCard(baseColor: selectedParticle.family.color, gradientColors: selectedParticle.family.gradient) {
            VStack(spacing: 14) {
                FPMetricRow(title: "Rest Mass", value: info.mass)
                FPMetricRow(title: "Electric Charge", value: info.charge)
                FPMetricRow(title: "Quantum Spin", value: info.spin)
                FPMetricRow(title: "Interacts Via", value: info.forces)
            }
        }
    }
    
    @ViewBuilder
    private func scienceCard(isWide: Bool) -> some View {
        FPDetailCard(
            title: "The Science",
            icon: "books.vertical.fill",
            baseColor: selectedParticle.family.color,
            gradientColors: selectedParticle.family.gradient
        ) {
            Text(selectedParticle.details.science)
                .font(.system(size: isWide ? 16 : 15, weight: .regular, design: .rounded))
                .lineSpacing(6)
                .foregroundStyle(.primary.opacity(0.92))
                .fixedSize(horizontal: false, vertical: true)
        }
    }
    
    @ViewBuilder
    private func analogyCard(isWide: Bool) -> some View {
        FPDetailCard(
            title: "The Simple Explanation",
            icon: "lightbulb.fill",
            baseColor: selectedParticle.family.color,
            gradientColors: selectedParticle.family.gradient
        ) {
            Text(selectedParticle.details.analogy)
                .font(.system(size: isWide ? 16 : 15, weight: .medium, design: .rounded))
                .lineSpacing(6)
                .foregroundStyle(.primary.opacity(0.95))
                .fixedSize(horizontal: false, vertical: true)
        }
    }
    
    @ViewBuilder
    private func misconceptionCard(isWide: Bool) -> some View {
        FPDetailCard(
            title: "Clearing Up Confusion",
            icon: "exclamationmark.triangle.fill",
            baseColor: selectedParticle.family.color,
            gradientColors: selectedParticle.family.gradient
        ) {
            Text(selectedParticle.details.misconception)
                .font(.system(size: isWide ? 16 : 15, weight: .regular, design: .rounded))
                .lineSpacing(6)
                .foregroundStyle(.primary.opacity(0.92))
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

// MARK: - Extracted Subviews (Prevents Swift Compiler Timeouts)

private struct FamilyFilterPill: View {
    let title: String
    let color: Color
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(.caption, design: .rounded, weight: .bold))
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .foregroundColor(isSelected ? .white : .secondary)
                .background(
                    Capsule()
                        .fill(isSelected ? color : Color.secondary.opacity(0.12))
                )
                .overlay(
                    Capsule().stroke(isSelected ? .clear : color.opacity(0.35), lineWidth: 1)
                )
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

private struct ParticleTileButton: View {
    let particle: FundamentalParticlesView.FundamentalParticle
    let isSelected: Bool
    let isDimmed: Bool
    let isWide: Bool
    let action: () -> Void
    
    var body: some View {
        let color = particle.family.color
        
        Button(action: action) {
            VStack(spacing: isWide ? 4 : 2) {
                Text(particle.symbol)
                    .font(.system(size: isWide ? 22 : 16, weight: .black, design: .rounded))
                    .foregroundColor(isSelected ? .white : color)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                
                Text(particle.shortLabel)
                    .font(.system(size: isWide ? 11 : 9, weight: .bold, design: .rounded))
                    .foregroundColor(isSelected ? .white.opacity(0.9) : .secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
            }
            .frame(maxWidth: .infinity)
            .frame(height: isWide ? 62 : 52)
            .background(
                ZStack {
                    if isSelected {
                        LinearGradient(
                            colors: particle.family.gradient,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    } else {
                        color.opacity(0.10)
                    }
                }
            )
            .clipShape(RoundedRectangle(cornerRadius: isWide ? 14 : 11, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: isWide ? 14 : 11, style: .continuous)
                    .stroke(isSelected ? .white.opacity(0.7) : color.opacity(0.35), lineWidth: isSelected ? 2 : 1)
            )
            .shadow(color: isSelected ? color.opacity(0.5) : .clear, radius: 8, y: 3)
            .scaleEffect(isSelected ? 1.04 : 1.0)
            .opacity(isDimmed ? 0.28 : 1.0)
            .contentShape(RoundedRectangle(cornerRadius: isWide ? 14 : 11, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

fileprivate struct FPMetricRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Text(title)
                .font(.system(.subheadline, design: .rounded, weight: .semibold))
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .font(.system(.headline, design: .rounded, weight: .heavy))
                .foregroundStyle(.primary)
                .multilineTextAlignment(.trailing)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

fileprivate struct FPDetailCard<Content: View>: View {
    var title: String? = nil
    var icon: String? = nil
    var baseColor: Color
    var gradientColors: [Color]
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            if let title = title, let icon = icon {
                HStack(spacing: 10) {
                    Image(systemName: icon)
                        .font(.title3.weight(.bold))
                        .foregroundStyle(
                            LinearGradient(colors: gradientColors, startPoint: .topLeading, endPoint: .bottomTrailing)
                        )
                    Text(title)
                        .font(.title3.weight(.heavy))
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Divider().opacity(0.5)
            }
            content()
                .frame(maxWidth: .infinity, alignment: .topLeading)
        }
        .padding(22)
        .background(
            ZStack {
                Rectangle().fill(.regularMaterial)
                LinearGradient(colors: gradientColors, startPoint: .topLeading, endPoint: .bottomTrailing)
                    .opacity(0.06)
            }
        )
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(baseColor.opacity(0.22), lineWidth: 1)
        )
        .shadow(color: baseColor.opacity(0.08), radius: 10, x: 0, y: 4)
    }
}

// MARK: - Animated Particle Family Visualizer

fileprivate struct ParticleStageVisualizer: View {
    let particle: FundamentalParticlesView.FundamentalParticle
    let isWide: Bool
    
    @State private var rotation: Double = 0
    @State private var pulse: Bool = false
    
    private var isNeutrino: Bool {
        particle == .electronNeutrino || particle == .muonNeutrino || particle == .tauNeutrino
    }
    
    var body: some View {
        let color = particle.family.color
        let coreSize: CGFloat = isWide ? 84 : 68
        
        ZStack {
            // Family-specific background physics visual
            switch particle.family {
            case .quark:
                // RGB Color-Charge Confinement Halo
                ForEach(0..<3, id: \.self) { i in
                    let ringColor: Color = [Color.red, Color.green, Color.blue][i]
                    Circle()
                        .stroke(ringColor.opacity(0.45), style: StrokeStyle(lineWidth: 2.5, dash: [10, 8]))
                        .frame(width: coreSize + CGFloat(36 + i * 24))
                        .rotationEffect(.degrees(rotation * (i % 2 == 0 ? 1 : -1)))
                }
                
            case .lepton:
                if isNeutrino {
                    // Ghostly phase-oscillation rings
                    ForEach(0..<4, id: \.self) { i in
                        Circle()
                            .stroke(color.opacity(0.35 - Double(i) * 0.07), style: StrokeStyle(lineWidth: 1.5, dash: [4, 6]))
                            .frame(width: coreSize + CGFloat(pulse ? 30 + i * 28 : 14 + i * 20))
                    }
                } else {
                    // Charged lepton field ripples
                    ForEach(0..<3, id: \.self) { i in
                        Ellipse()
                            .stroke(color.opacity(0.45), lineWidth: 2)
                            .frame(width: coreSize * 2.1, height: coreSize * 0.85)
                            .rotationEffect(.degrees(rotation + Double(i * 60)))
                    }
                }
                
            case .gaugeBoson:
                // Force-carrier radiant wave rings
                ForEach(0..<4, id: \.self) { i in
                    Circle()
                        .stroke(
                            LinearGradient(colors: particle.family.gradient, startPoint: .top, endPoint: .bottom),
                            lineWidth: 2.5
                        )
                        .frame(width: coreSize + CGFloat(pulse ? 20 + i * 30 : 10 + i * 18))
                        .opacity(pulse ? 0.15 : 0.65)
                }
                
            case .scalarBoson:
                // Higgs Field Lattice Grid
                ForEach(0..<3, id: \.self) { i in
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .stroke(color.opacity(0.4), lineWidth: 2)
                        .frame(width: coreSize + CGFloat(35 + i * 26), height: coreSize + CGFloat(35 + i * 26))
                        .rotationEffect(.degrees(rotation * 0.5 + Double(i * 30)))
                        .scaleEffect(pulse ? 1.06 : 0.94)
                }
            }
            
            // Volumetric Core Sphere
            ZStack {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [.white.opacity(0.85), color, color.opacity(0.4)],
                            center: .topLeading,
                            startRadius: 4,
                            endRadius: coreSize * 0.7
                        )
                    )
                    .frame(width: coreSize, height: coreSize)
                    .opacity(isNeutrino ? 0.55 : 1.0)
                    .overlay(
                        Circle().stroke(.white.opacity(0.65), lineWidth: 1.5)
                    )
                    .shadow(color: color.opacity(0.8), radius: 22)
                    .scaleEffect(pulse ? 1.05 : 0.97)
                
                Text(particle.symbol)
                    .font(.system(size: isWide ? 34 : 26, weight: .black, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.4), radius: 3, y: 2)
            }
        }
        .onAppear {
            withAnimation(.linear(duration: 14).repeatForever(autoreverses: false)) {
                rotation = 360
            }
            withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) {
                pulse = true
            }
        }
    }
}

#Preview {
    NavigationStack {
        FundamentalParticlesView()
            .preferredColorScheme(.dark)
    }
}

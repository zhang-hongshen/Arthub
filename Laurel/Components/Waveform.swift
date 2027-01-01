//
//  Waveform.swift
//  Laurel
//
//  Created by 张鸿燊 on 14/3/2024.
//

import SwiftUI

struct Waveform: View {
    var animated: Bool = false
    
    @State private var animationTrigger: Bool = false
    
    private let barCount = 6
    private let spacing: CGFloat = 1
    private let animation = Animation.easeInOut(duration: 0.25)
        .repeatForever(autoreverses: true)
    
    var body: some View {
        GeometryReader { proxy in
            let remainingWidth = proxy.size.width - CGFloat(barCount - 1) * spacing
            let width = max(0, remainingWidth / CGFloat(barCount))
            let heightRange: ClosedRange<CGFloat> = 1...max(1, proxy.size.height)
            
            HStack(spacing: spacing) {
                ForEach(0..<barCount, id: \.self) { _ in
                    RoundedRectangle(cornerRadius: width / 2)
                        .frame(width: width,
                               height: animated ? .random(in: heightRange) : 0)
                }
                .animation(animated ? animation : .none,
                           value: animationTrigger)
            }
            .onAppear {
                animationTrigger.toggle()
            }
        }
    }
}

#Preview {
    Waveform(animated: true)
        .frame(width: 30, height: 20)
}

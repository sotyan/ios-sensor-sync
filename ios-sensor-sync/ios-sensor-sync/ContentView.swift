//
//  ContentView.swift
//  ios-sensor-sync
//
//  Created by k24098kk on 2026/06/17.
//

import SwiftUI

enum AppMode {
    case selector, central, peripheral
}

struct ContentView: View {
    @State private var selectedMode: AppMode = .selector

    var body: some View {
        switch selectedMode {
        case .selector:
            ModeSelector(onSelect: { selectedMode = $0 })
        case .central:
            NavigationStack {
                CentralView()
                    .toolbar {
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button("戻る") { selectedMode = .selector }
                        }
                    }
            }
        case .peripheral:
            NavigationStack {
                PeripheralView()
                    .toolbar {
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button("戻る") { selectedMode = .selector }
                        }
                    }
            }
        }
    }
}

struct ModeSelector: View {
    let onSelect: (AppMode) -> Void

    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            VStack(spacing: 8) {
                Text("iOS Sensor Sync")
                    .font(.largeTitle.bold())
                Text("モードを選択してください")
                    .foregroundColor(.secondary)
            }
            VStack(spacing: 16) {
                Button { onSelect(.central) } label: {
                    ModeCard(icon: "antenna.radiowaves.left.and.right",
                             title: "親機（Central）",
                             description: "加速度データを受信・表示する")
                }
                Button { onSelect(.peripheral) } label: {
                    ModeCard(icon: "iphone.radiowaves.left.and.right",
                             title: "子機（Peripheral）",
                             description: "加速度センサーのデータを送信する")
                }
            }
            Spacer()
        }
        .padding(.horizontal, 24)
    }
}

#Preview {
    ContentView()
}

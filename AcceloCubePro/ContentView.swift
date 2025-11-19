//
//  ContentView.swift
//  AcceloCubePro
//
//  Created by Lavonde Dunigan on 11/15/25.
//
import SwiftUI

struct ContentView: View {
    //@ObservedObject var vm: MotionVM
    @StateObject private var vm = MotionVM()
    
    var body: some View {
        VStack{
            SceneViewBridge(vm: vm)
                .frame(minHeight: 320)
                .overlay(statusHUD,alignment: .topLeading)
            Divider()

            Controls
                .onAppear { vm.start() }
                .onDisappear { vm.stop() }
                .padding()
        }

        
    }
    
    private var statusHUD: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(vm.status)
                .font(.system(.caption, design: .rounded))
                .foregroundStyle(.white)
                .padding(.horizontal, 8).padding(.vertical, 4)
                .background(.black.opacity(0.5))
                .clipShape(RoundedRectangle(cornerRadius: 0))
            Text(String(format: "Latency: %.if ms", vm.sampleLatencyMs))
                .font(.system(.caption2, design: .rounded))
                .foregroundStyle(.white.opacity(0.9))
                .padding(.horizontal, 8).padding(.vertical, 2)
                .background(.black.opacity(0.4))
                .clipShape(RoundedRectangle(cornerRadius: 6))
        }
        .padding()
    }
    private var Controls: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Toggle(vm.usingDeviceMotion ? "Running" : "Stopped", isOn: Binding( get: { vm.usingDeviceMotion }, set: { _ in vm.toggle() }
                                                                                  ))
                .toggleStyle(SwitchToggleStyle(tint: .teal))
                Spacer()
                Button("Re-center") {vm.recenter()} }
            Button("Calibrate Neutral") {
                //captureNeutral()
            }
        }
        
        return VStack(alignment: .leading) {
            HStack {
                Text("Sample Hz")
                Spacer()
                Picker("Sample Hz", selection: $vm.cfg.sampleHz) {
                    Text("30").tag(30.0)
                    Text("60").tag(60.0)
                    Text("100").tag(100.0)
                }
                .pickerStyle(.segmented)
                .frame(maxWidth: 240)
                Button("Apply") { vm.applySampleRate() }
            }
            
            VStack(alignment: .leading) {
                Text("Smoothing (LPF)")
                Slider(value: $vm.cfg.smoothing, in: 0...0.98)
                Text(String(format: "%.2f", vm.cfg.smoothing)).font(.caption).foregroundStyle(.secondary)
            }
        }
    }
}
#Preview {
    ContentView()
}

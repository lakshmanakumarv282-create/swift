import SwiftUI

struct DraggableFocusScreen: View {
    @State private var point = CGPoint(x: 150, y: 150)

    var body: some View {
        VStack {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.black.opacity(0.8))
                Image(systemName: "viewfinder")
                    .font(.system(size: 40))
                    .foregroundStyle(.yellow)
                    .position(point)
            }
            .frame(width: 300, height: 300)
            .gesture(DragGesture(minimumDistance: 0).onChanged { value in
                point = CGPoint(
                    x: min(max(value.location.x, 20), 280),
                    y: min(max(value.location.y, 20), 280)
                )
            })
            Text("X: \(Int(point.x)), Y: \(Int(point.y))")
            Button("Reset focus") { point = CGPoint(x: 150, y: 150) }
        }
        .padding()
    }
}

@main
struct DraggableFocusApp: App {
    var body: some Scene {
        WindowGroup { DraggableFocusScreen() }
    }
}

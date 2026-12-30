import SwiftUI

// 開頭畫面
struct SplashView: View {
    @State private var glow = false

    var body: some View {
        ZStack {
            Color("LaunchBackground")
                .ignoresSafeArea()

            VStack(spacing: 16) {
                Image("LaunchLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .shadow(color: .red, radius: glow ? 30 : 5)
                    .scaleEffect(glow ? 1.08 : 0.92)

                Text("紅石入門")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                Text("Minecraft Redstone 電子書")
                    .font(.headline)
                    .foregroundStyle(.white.opacity(0.7))
            }
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true)) {
                glow = true
            }
        }
    }
}

#Preview {
    SplashView()
}

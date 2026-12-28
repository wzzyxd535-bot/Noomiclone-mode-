import SwiftUI

struct ContentView: View {
    private let accent = Color.cyan

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.04, green: 0.06, blue: 0.15),
                    Color(red: 0.13, green: 0.09, blue: 0.27)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 25) {
                VStack(spacing: 8) {
                    Text("NOOMICLONE MODE")
                        .font(.system(size: 28, weight: .black))
                        .foregroundStyle(.white)

                    Text("TRICK DETECTOR • VERSION 0.1")
                        .font(.caption.bold())
                        .tracking(2)
                        .foregroundStyle(accent)
                }

                Spacer()

                Image(systemName: "figure.gymnastics")
                    .font(.system(size: 85))
                    .foregroundStyle(accent)

                Text("Ожидание распознавания")
                    .font(.title2.bold())
                    .foregroundStyle(.white)

                Text("Здесь будут отображаться распознанные трюки NoomiClone.")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white.opacity(0.7))
                    .padding(.horizontal)

                VStack(alignment: .leading, spacing: 12) {
                    Text("ПОСЛЕДНИЙ ТРЮК")
                        .font(.caption.bold())
                        .foregroundStyle(accent)

                    Text("Пока трюков нет")
                        .foregroundStyle(.white)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(.white.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 18))

                Spacer()

                Text("NOOMICLONE MODE • PROTOTYPE")
                    .font(.caption2)
                    .foregroundStyle(.white.opacity(0.4))
            }
            .padding(24)
        }
        .preferredColorScheme(.dark)
    }
}

import SwiftUI

struct KartaWidok: View {
    let tytul: String
    let tresc: String
    let podpis: String
    let kolorTla: Color
    
    var body: some View {
        VStack(spacing: 20) {
            Text(tytul)
                .font(.caption.bold())
                .foregroundStyle(.secondary)
            
            Spacer()
            
            Text(tresc)
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .multilineTextAlignment(.center)
            
            Spacer()
            
            Text(podpis)
                .font(.footnote)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(kolorTla)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(.quaternary, lineWidth: 1)
        )
    }
}

import SwiftUI

struct ContentView2: View {
    @State private var colection1 = MojeDane.zestawfiszek
    
    @State private var czyOdwrocona = false
    @State private var losowaFiszka = 0
    @State private var opanowaneFiszki = 0
    @State private var pozostaloDoOpanowania = MojeDane.zestawfiszek.count
    @State private var doUsuniecia = false
    @State private var ifDalej = false
    @State private var ifButtonWcisniety = false
    
    
    
    var body: some View {
        let przyklad = Fiszka(
            kategoria: colection1[losowaFiszka].kategoria,
            pytanie: colection1[losowaFiszka].pytanie,
            wzor: colection1[losowaFiszka].wzor,
            wskazowka: colection1[losowaFiszka].wzor
        )
        VStack(spacing: 30) {
            Text(przyklad.kategoria)
                .font(.headline)
                .foregroundStyle(.secondary)
                ZStack {
                    // PRZÓD FISZKI (Pytanie)
                    if !colection1.isEmpty{
                        KartaWidok(
                            tytul: "PYTANIE",
                            tresc: przyklad.pytanie,
                            podpis: "Dotknij, aby zobaczyć wzór",
                            kolorTla: Color.blue.opacity(0.1)
                        )
                        .opacity(czyOdwrocona ? 0 : 1)
                    }
                    // TYŁ FISZKI (Wzór)
                    KartaWidok(
                        tytul: "WZÓR",
                        tresc: przyklad.wzor,
                        podpis: przyklad.wskazowka,
                        kolorTla: Color.green.opacity(0.15)
                    )
                    .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
                    .opacity(czyOdwrocona ? 1 : 0)
                }
                .frame(height: 320)
                .rotation3DEffect(
                    .degrees(czyOdwrocona ? 180 : 0),
                    axis: (x: 0, y: 1, z: 0)
                )
                .onTapGesture {
                    if czyOdwrocona {
                        NowaFiszka()    
                    }
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                        czyOdwrocona.toggle()
                    }
                }
                .disabled(ifDalej)
            
            Text("Ile już opanowałeś: \(opanowaneFiszki)")
            Text("Pozostalo do opanowania: \(pozostaloDoOpanowania)")
            if czyOdwrocona {
                Button("Umiem") {
                    oznaczJakoOpanowane()
                }
                .buttonStyle(.borderedProminent) // Nadaje ładne, wypełnione tło w stylu iOS
                .tint(.green) // Zmienia kolor przycisku na zielony
                .disabled(ifButtonWcisniety)
            }
        }
        .padding()
    }
    func NowaFiszka(){
        ifButtonWcisniety=false
        if !colection1.isEmpty{
            print("Nowa Fiszka")
            if doUsuniecia==true{
                colection1.remove(at: losowaFiszka)
                doUsuniecia=false
            }
            losowaFiszka = MetodyPomocnicze.LosujFiszke(x: colection1.count-1)
           }else{
               print("plansza zakonczenia")
           }
    }
    
    func oznaczJakoOpanowane(){
        print("opanowane")
        ifButtonWcisniety=true
        opanowaneFiszki=opanowaneFiszki+1
        pozostaloDoOpanowania=pozostaloDoOpanowania-1
        doUsuniecia=true
        if colection1.count==1{
            print("brawo - opanowales wszystkie")
            ifDalej=true
        }
    }
}




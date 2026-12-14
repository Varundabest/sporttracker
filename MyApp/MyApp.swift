import SwiftUI

enum StatType: String, CaseIterable {
    case percent = "%"
    case points = "P"
    case time = "T"

    var title: String {
        switch self {
        case .percent: return "Win %"
        case .points: return "Points"
        case .time: return "Time"
        }
    }
}

struct Sport: Identifiable {
    let id = UUID()
    var name: String
    var icon: String
    var wins = 0
    var games = 0
    var points = 0
    var minutes = 0
    var notes = ""

    var winPercent: Int {
        if games == 0 { return 0 }
        return wins * 100 / games
    }
}

struct StartView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                Text("Sport Tracker")
                    .font(.largeTitle)
                    .bold()
                    .padding(40)
                    .border(.red, width: 3)

                NavigationLink("Start") {
                    TrackerView()
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)

                Text("Pick a stat on the left and keep track of your sports.")
                    .padding()
                    .border(.red, width: 2)
            }
            .padding()
        }
    }
}

struct TrackerView: View {
    @State var selectedStat = StatType.percent

    @State var sports = [
        Sport(name: "Soccer", icon: "soccerball"),
        Sport(name: "Basketball", icon: "basketball"),
        Sport(name: "Tennis", icon: "tennis.racket")
    ]

    var body: some View {
        HStack {
            // stat types
            VStack(spacing: 20) {
                ForEach(StatType.allCases, id: \.self) { stat in
                    VStack {
                        Text(stat.rawValue)
                            .font(.title2)
                            .bold()
                            .foregroundColor(selectedStat == stat ? .white : .red)
                            .frame(width: 50, height: 50)
                            .background(Circle().fill(selectedStat == stat ? .red : .clear))
                            .overlay(Circle().stroke(.red, lineWidth: 2))
                            .onTapGesture {
                                selectedStat = stat
                            }
                        Text(stat.title)
                            .font(.caption)
                    }
                }
                Spacer()
            }
            .padding(.top)
            .frame(width: 90)

            Divider()

            // sports
            ScrollView {
                VStack(spacing: 25) {
                    ForEach($sports) { $sport in
                        SportRow(sport: $sport, stat: selectedStat)
                    }
                }
                .padding()
            }
        }
        .border(.red, width: 3)
        .padding()
        .navigationTitle("Tracker")
        .toolbar {
            Button("Add") {
                sports.append(Sport(name: "New Sport", icon: "figure.run"))
            }
        }
    }
}

struct SportRow: View {
    @Binding var sport: Sport
    var stat: StatType

    var body: some View {
        HStack(spacing: 15) {
            VStack {
                TextField("Name", text: $sport.name)
                    .multilineTextAlignment(.center)
                    .frame(width: 110)
                    .border(.red, width: 2)

                Image(systemName: sport.icon)
                    .font(.system(size: 35))
                    .foregroundColor(.red)
                    .frame(width: 90, height: 90)
                    .overlay(Circle().stroke(.red, lineWidth: 3))
            }

            VStack(alignment: .leading) {
                switch stat {
                case .percent:
                    Text("Win %: \(sport.winPercent)%")
                        .bold()
                    Stepper("Wins: \(sport.wins)", value: $sport.wins, in: 0...sport.games)
                    Stepper("Games: \(sport.games)", value: $sport.games, in: sport.wins...999)
                case .points:
                    Stepper("Points: \(sport.points)", value: $sport.points, in: 0...9999)
                case .time:
                    Stepper("Minutes: \(sport.minutes)", value: $sport.minutes, in: 0...9999, step: 5)
                }
                TextField("Notes", text: $sport.notes)
            }
        }
    }
}

@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            StartView()
        }
    }
}

#Preview {
    StartView()
}

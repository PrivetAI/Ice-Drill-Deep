import SwiftUI

struct ContentView: View {
    @State private var depth: Double = 0.0
    @State private var isDrilling: Bool = false
    
    var body: some View {
        ZStack {
            Color.blue.edgesIgnoringSafeArea(.all)
            
            VStack {
                Text("Ice Drill Deep")
                    .font(.largeTitle)
                    .foregroundColor(.white)
                    .padding()
                
                Spacer()
                
                Text("Depth: \(String(format: "%.1f", depth)) m")
                    .font(.title)
                    .foregroundColor(.white)
                
                Spacer()
                
                Button(action: {
                    self.isDrilling.toggle()
                    if self.isDrilling {
                        startDrilling()
                    }
                }) {
                    Text(isDrilling ? "Stop Drilling" : "Start Drilling")
                        .font(.headline)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                }
                .padding()
            }
        }
    }
    
    func startDrilling() {
        Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { timer in
            if !self.isDrilling {
                timer.invalidate()
            } else {
                self.depth += 0.1
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

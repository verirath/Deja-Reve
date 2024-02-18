import SwiftUI
import LocalAuthentication

struct Settings: View {
    @Environment(\.openURL) var openURL
    @ObservedObject var userPreferences = UserPreferences()
    
    @State private var descr = ""
    
    var body: some View {
        NavigationView {
            ZStack { // Base layer for background
                Image("Stars")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                    .opacity(0.8)
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 20) {
                    Toggle(isOn: $userPreferences.isFaceIDEnabled) {
                        Text(LocalizedStringKey("settingsFaceId"))
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(
                                color: Color.primary.opacity(0.3),
                                radius: 3,
                                x: 0,
                                y: 2)
                    }
                    .toggleStyle(SwitchToggleStyle(tint: .purple))
                    .padding()
                    
                    Spacer()
                    
                    Button(LocalizedStringKey("settingsContactButton")) {
                        let email = "verenarath@edu.aau.at"
                        let subject = "Question,Ideas,..."
                        let body = ""
                        if let url = URL(string: "mailto:\(email)?subject=\(subject.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")&body=\(body.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")") {
                            openURL(url)
                        }
                    }
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(
                        color: Color.primary.opacity(0.3),
                        radius: 3,
                        x: 0,
                        y: 2)
                    .listRowBackground(Color.clear)
                    .padding()
                    .background(.ultraThinMaterial)
                    .mask {
                        RoundedRectangle(cornerRadius: 20)
                    }
                    .frame(maxWidth: .infinity)
                    Spacer()
                        .padding()
                }
                .padding(.top, 1) // Adjust this value to match your design preferences
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack{
                        Text(LocalizedStringKey("settings"))
                            .font(.system(size: 35, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .padding(.top)
                            .shadow(
                                color: Color.primary.opacity(0.3),
                                radius: 3,
                                x: 0,
                                y: 2)
                        Image(systemName: "moon.stars.fill")
                            .foregroundColor(.white)
                        Spacer()
                        
                    }
                }
                
            }
            
        }
    }
}

// Preview structure
struct Settings_Previews: PreviewProvider {
    static var previews: some View {
        Settings()
    }
}

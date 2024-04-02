import SwiftUI
import Vision
import Speech

struct AddDream: View {
    
    @Environment (\.dismiss) var dismiss
    @Environment(\.modelContext) private var modelContext
    
    @State private var dreamDate: Date = Date()
    @State private var title = ""
    @State private var descr = ""
    @State private var mood = Mood.Happy
    @State private var connection = Connection.None
    @State private var comment = ""
    @State private var showDocumentCamera = false
    @State private var scannedImages = [UIImage]()
    
    @StateObject private var speechRecognitionManager = SpeechRecognitionManager()
    
    var body: some View {
        
        ZStack{
            GeometryReader{ geometry in
                
                Image("Stars")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .edgesIgnoringSafeArea(.all)
                    .opacity(0.8)
            }
            
            ScrollView(.vertical, showsIndicators: true){
                    VStack(spacing: 20){
                    
                        VStack(alignment: .leading) {
                            Section{
                                Text(LocalizedStringKey("addDreamTitle"))
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    .shadow(
                                        color: Color.primary.opacity(0.3),
                                        radius: 3,
                                        x: 0,
                                        y: 2)
                                TextField(LocalizedStringKey("titlePlaceholder"), text: $title)
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                
                            }
                        }.listRowBackground(Color.clear)
                            .padding()
                            .background(.ultraThinMaterial)
                            .mask {
                                RoundedRectangle(cornerRadius: 20)
                            }
                            .padding(.top, 20)
                            .padding(.bottom, 10)
                            .padding(.leading, 30)
                            .padding(.trailing, 50)
                        
                    HStack {
                        Section{
                            Text(LocalizedStringKey("addDreamDate"))
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .shadow(
                                    color: Color.primary.opacity(0.3),
                                    radius: 3,
                                    x: 0,
                                    y: 2)
                            DatePicker(selection: $dreamDate, displayedComponents: .date) {}
                                .tint(.purple)
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                            
                            
                        }
                    }.listRowBackground(Color.clear)
                        .padding()
                        .background(.ultraThinMaterial)
                        .mask {
                            RoundedRectangle(cornerRadius: 20)
                        }
                        .padding(.top, 20)
                        .padding(.bottom, 10)
                        .padding(.leading, 30)
                        .padding(.trailing, 50)
             
                    
                        VStack(alignment: .leading) {
                            Section{
                                Text(LocalizedStringKey("addDreamDescription"))
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    .shadow(
                                        color: Color.primary.opacity(0.3),
                                        radius: 3,
                                        x: 0,
                                        y: 2)
                                
                            TextField(LocalizedStringKey("descriptionPlaceholder"), text: $descr, axis: .vertical)
                                .onChange(of: speechRecognitionManager.transcribedText) { newValue in
                                    descr = newValue
                                }
                                Spacer()
                                Spacer()
                                HStack {
                                    Button(action: {
                                        speechRecognitionManager.startTranscription()
                                    }) {
                                        Image(systemName: "record.circle")
                                    }  .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .shadow(
                                            color: Color.primary.opacity(0.3),
                                            radius: 3,
                                            x: 0,
                                            y: 2)
                                    
                                    Button(action: {
                                        speechRecognitionManager.stopTranscription()
                                    }) {
                                        Image(systemName: "stop.fill")
                                    }  .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .shadow(
                                            color: Color.primary.opacity(0.3),
                                            radius: 3,
                                            x: 0,
                                            y: 2)
                                    
                                    Button(action: {
                                        showDocumentCamera = true
                                    }) {
                                        Image(systemName: "camera.fill")
                                        
                                    }
                                }
                        }  .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                   }.listRowBackground(Color.clear)
                                .padding()
                                .background(.ultraThinMaterial)
                                .mask {
                                    RoundedRectangle(cornerRadius: 20)
                            }
                                .padding(.top, 20)
                                .padding(.bottom, 10)
                                .padding(.leading, 30)
                                .padding(.trailing, 50)
                     
                    VStack (alignment: .leading){
                        Section{
                            Text(LocalizedStringKey("addDreamMood"))
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .shadow(
                                    color: Color.primary.opacity(0.3),
                                    radius: 3,
                                    x: 0,
                                    y: 2)
                            Picker("",selection: $mood) {
                                ForEach(Mood.allCases) { mood in
                                    Text(mood.localized)
                                    
                                }
                            }
                            .pickerStyle(.wheel)
                            .frame(minHeight: 100, maxHeight:150)
                        }
                    }.listRowBackground(Color.clear)
                        .padding()
                        .background(.ultraThinMaterial)
                        .mask {
                            RoundedRectangle(cornerRadius: 20)
                        }
                        .padding(.top, 20)
                        .padding(.bottom, 10)
                        .padding(.leading, 30)
                        .padding(.trailing, 50)
                    
                        VStack (alignment: .leading){
                            Section{
                                Text(LocalizedStringKey("addDreamConnection"))
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    .shadow(
                                        color: Color.primary.opacity(0.3),
                                        radius: 3,
                                        x: 0,
                                        y: 2)
                                Picker("",selection: $connection) {
                                    ForEach(Connection.allCases) { connection in
                                        Text(connection.localized)
                                        
                                    }
                                }
                                .pickerStyle(.wheel)
                                .frame(minHeight: 100, maxHeight:150)
                            }
                        }.listRowBackground(Color.clear)
                            .padding()
                            .background(.ultraThinMaterial)
                            .mask {
                                RoundedRectangle(cornerRadius: 20)
                            }
                            .padding(.leading, 30)
                            .padding(.trailing, 50)
                        
                        VStack(alignment: .leading) {
                            Section{
                                Text(LocalizedStringKey("addDreamComment"))
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    .shadow(
                                        color: Color.primary.opacity(0.3),
                                        radius: 3,
                                        x: 0,
                                        y: 2)
                                TextField(LocalizedStringKey("commentPlaceholder"), text: $comment, axis: .vertical)
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                
                            }
                        }.listRowBackground(Color.clear)
                            .padding()
                            .background(.ultraThinMaterial)
                            .mask {
                                RoundedRectangle(cornerRadius: 20)
                            }
                            .padding(.top, 20)
                            .padding(.bottom, 10)
                            .padding(.leading, 30)
                            .padding(.trailing, 50)
                    
                    Button {
                        addItem(Dream(timestamp: dreamDate, title: title, descr: descr, mood: mood, connection: connection, comments: comment ))
                        dismiss()
                    }
                label: {
                    HStack {
                        Image(systemName: "plus")
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(
                                color: Color.primary.opacity(0.3),
                                radius: 3,
                                x: 0,
                                y: 2)
                        Text(LocalizedStringKey("addDreamButton"))
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(
                                color: Color.primary.opacity(0.3),
                                radius: 3,
                                x: 0,
                                y: 2)
                        
                    }
                }
                .listRowBackground(Color.clear)
                .padding()
                .background(.ultraThinMaterial)
                .mask {
                    RoundedRectangle(cornerRadius: 20)
                }
                .padding(.top, 20)
                .padding(.bottom, 10)
                .padding(.leading, 30)
                .padding(.trailing, 50)
                    
                }
                .sheet(isPresented: $showDocumentCamera) {
                    DocumentCameraView { scan in
                        for pageIndex in 0..<scan.pageCount {
                            let image = scan.imageOfPage(at: pageIndex)
                            scannedImages.append(image)
                            recognizeText(from: image)
                        }
                    }
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        HStack{
                            Text(LocalizedStringKey("headlineAddDream"))
                                .font(.system(size: 25, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .padding(.top)
                                .shadow(
                                    color: Color.primary.opacity(0.3),
                                    radius: 3,
                                    x: 0,
                                    y: 2)
                            Image(systemName: "moon.stars.fill")
                                .font(.system(size: 20, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .padding(.top)
                                .shadow(
                                    color: Color.primary.opacity(0.3),
                                    radius: 3,
                                    x: 0,
                                    y: 2)
                        }
                    }
                }
            }
        }
        
    }
    
    private func addItem(_ dream: Dream) {
        withAnimation {
            modelContext.insert(dream)
        }
    }
    
    func recognizeText(from image: UIImage) {
        guard let cgImage = image.cgImage else { return }
        
        let request = VNRecognizeTextRequest { (request, error) in
            guard error == nil else {
                print("Error in text recognition: \(error!.localizedDescription)")
                return
            }
            
            guard let observations = request.results as? [VNRecognizedTextObservation] else {
                print("No text observations")
                return
            }
            
            let recognizedText = observations.compactMap { observation in
                observation.topCandidates(1).first?.string
            }.joined(separator: "\n")
            
            DispatchQueue.main.async {
                self.descr += recognizedText
            }
        }
        
        let requestHandler = VNImageRequestHandler(cgImage: cgImage, options: [:])
        try? requestHandler.perform([request])
    }
}


#Preview {
    AddDream()
}



import SwiftUI
import Vision
import AVFoundation
import Speech

struct AddDream: View {
    
    @Environment (\.dismiss) var dismiss
    @Environment(\.modelContext) private var modelContext
    
    @State private var dreamDate: Date = Date()
    @State private var title = ""
    @State private var descr = ""
    @State private var mood = Mood.Happy
    @State private var showDocumentCamera = false
    @State private var scannedImages = [UIImage]()
    
    @StateObject private var speechRecognitionManager = SpeechRecognitionManager()
    
    var body: some View {
        GeometryReader{ geometry in
        ZStack{
            
            Image("Stars")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .opacity(/*@START_MENU_TOKEN@*/0.8/*@END_MENU_TOKEN@*/)
            
            ScrollView(.vertical, showsIndicators: true){
                    VStack(spacing: 20){
                        
                    HStack {
                        Section{
                            Text("When was your dream?")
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
                            Text("How do you want to name your dream?")
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .shadow(
                                    color: Color.primary.opacity(0.3),
                                    radius: 3,
                                    x: 0,
                                    y: 2)
                            TextField("Title", text: $title)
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
                    
                        VStack {
                                   TextField("Description", text: $descr, axis: .vertical)
                                       .onChange(of: speechRecognitionManager.transcribedText) { newValue in
                                           descr = newValue
                                       }
                                   Button("Start Transcription") {
                                       speechRecognitionManager.startTranscription()
                                   }
                                   Button("Stop Transcription") {
                                       speechRecognitionManager.stopTranscription()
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
                        
//                    VStack (alignment: .leading) {
//                        Section{
//                            Text("What was your dream about?")
//                                .font(.system(size: 15, weight: .bold, design: .rounded))
//                                .foregroundColor(.white)
//                                .shadow(
//                                    color: Color.primary.opacity(0.3),
//                                    radius: 3,
//                                    x: 0,
//                                    y: 2)
//                            
//                            
//                            TextField("Description", text: $descr, axis: .vertical)
//                                .lineLimit(1...40)
//                                .font(.system(size: 15, weight: .bold, design: .rounded))
//                                .foregroundColor(.white)
//                            
//                            HStack{
//                                Button(action: {
//                                    do {
//                                        try speechRecognitionManager.startListening()
//                                    } catch {
//                                        print("Failed to start listening")
//                                    }
//                                }) {
//                                    Image(systemName: "mic.fill")
//                                        .padding()
//                                }
//                                .font(.system(size: 15, weight: .bold, design: .rounded))
//                                .foregroundColor(.white)
//                                
//                                Button(action: {
//                                    showDocumentCamera = true
//                                }) {
//                                    Image(systemName: "camera.fill")
//                                        .padding()
//                                }
//                                .font(.system(size: 15, weight: .bold, design: .rounded))
//                                .foregroundColor(.white)
//                            }
//                            
//                        }
//                    }.listRowBackground(Color.clear)
//                        .padding()
//                        .background(.ultraThinMaterial)
//                        .mask {
//                            RoundedRectangle(cornerRadius: 20)
//                        }
//                        .padding(.top, 20)
//                        .padding(.bottom, 10)
//                        .padding(.leading, 30)
//                        .padding(.trailing, 50)
                    
                    VStack (alignment: .leading){
                        Section{
                            Text("Which mood did your dream have?")
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .shadow(
                                    color: Color.primary.opacity(0.3),
                                    radius: 3,
                                    x: 0,
                                    y: 2)
                            Picker("",selection: $mood ) {
                                ForEach(Mood.allCases) { mood in
                                    Text(mood.rawValue.capitalized)
                                    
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
                    
                    
                    Button {
                        addItem(Dream(timestamp: dreamDate, title: title, descr: descr, mood: mood))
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
                        Text("Add your Dream")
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
                
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        HStack{
                            Text("New Dream")
                                .font(.system(size: 35, weight: .bold, design: .rounded))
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
                
                .navigationBarTitleDisplayMode(.inline)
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



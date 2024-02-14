import SwiftUI
import Vision
import AVFoundation

struct AddDream: View {
    
    @Environment (\.dismiss) var dismiss

    
    @State private var dreamDate: Date = Date()
    @State private var title = ""
    @State private var descr = ""
    @State private var mood = Mood.Happy
    @State private var showDocumentCamera = false
    @State private var scannedImages = [UIImage]()
    
    
    let onSaveDream: (Dream) -> Void
    
    var body: some View {
        NavigationView{
    
            Form {
               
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
                            .shadow(
                                color: Color.primary.opacity(0.3),
                                radius: 3,
                                x: 0,
                                y: 2)
                    }
                }.listRowBackground(Color.clear)
                    .padding()
                    .background(.ultraThinMaterial)
                    .mask {
                        RoundedRectangle(cornerRadius: 20)
                    }
                
                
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
                            .shadow(
                                color: Color.primary.opacity(0.3),
                                radius: 3,
                                x: 0,
                                y: 2)
                    }
                }.listRowBackground(Color.clear)
                    .padding()
                    .background(.ultraThinMaterial)
                    .mask {
                        RoundedRectangle(cornerRadius: 20)
                    }
                
                VStack (alignment: .leading) {
                    Section{
                        Text("What was your dream about?")
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(
                                color: Color.primary.opacity(0.3),
                                radius: 3,
                                x: 0,
                                y: 2)
                        
                        
                        TextField("Description", text: $descr, axis: .vertical)
                            .modifier(TextFieldCameraButton(text: $descr, action: {
                                showDocumentCamera = true
                            }))
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(
                                color: Color.primary.opacity(0.3),
                                radius: 3,
                                x: 0,
                                y: 2)
                    }
                }.listRowBackground(Color.clear)
                    .padding()
                    .background(.ultraThinMaterial)
                    .mask {
                        RoundedRectangle(cornerRadius: 20)
                    }
                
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
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(
                                color: Color.primary.opacity(0.3),
                                radius: 3,
                                x: 0,
                                y: 2)
                    }
                }.listRowBackground(Color.clear)
                    .padding()
                    .background(.ultraThinMaterial)
                    .mask {
                        RoundedRectangle(cornerRadius: 20)
                    }
                
                Button {
                    onSaveDream(Dream(timestamp: dreamDate, title: title, descr: descr, mood: mood))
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
            .background{
                Image("Stars")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                    .opacity(/*@START_MENU_TOKEN@*/0.8/*@END_MENU_TOKEN@*/)
            }
            .scrollContentBackground(.hidden)
            .background(ignoresSafeAreaEdges: .all)
            //            .navigationTitle("New Dream")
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
    
//    var audioRecorder: AVAudioRecorder?
//
//    func setupRecorder() throws {
//        let recordingSettings = [AVFormatIDKey: kAudioFormatMPEG4AAC, AVSampleRateKey: 12000, AVNumberOfChannelsKey: 1, AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue]
//        let documentPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
//        let audioFilename = documentPath.appendingPathComponent("recording.m4a")
//        
//        audioRecorder = try AVAudioRecorder(url: audioFilename, settings: recordingSettings)
//        audioRecorder?.prepareToRecord()
//    }
//    
//    func requestRecordPermission() {
//        AVAudioSession.sharedInstance().requestRecordPermission { granted in
//            if granted {
//                // Permission granted
//            } else {
//                // Handle permission denied
//            }
//        }
//    }
//    
//    func setupAudioSession() throws {
//        let audioSession = AVAudioSession.sharedInstance()
//        try audioSession.setCategory(.playAndRecord, mode: .default)
//        try audioSession.setActive(true)
//    }
    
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

struct TextFieldCameraButton: ViewModifier {
    @Binding var text: String
    
    let action: () -> Void
    
    func body(content: Content) -> some View {
        HStack {
            content
            
            Button(
                action: action,
                label: {
                    Image(systemName: "text.viewfinder")
                        .foregroundColor(Color(UIColor.opaqueSeparator))
                }
            )
        }
    }
}



#Preview {
    AddDream(onSaveDream: {dream in print(dream)})
}

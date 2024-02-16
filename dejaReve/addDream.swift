import SwiftUI
import Vision
import AVFoundation

struct AddDream: View {
    
    @Environment (\.dismiss) var dismiss

    @ObservedObject var vm = VoiceViewModel()
       
       @State private var showingList = false
       @State private var showingAlert = false
       
       @State private var effect1 = false
       @State private var effect2 = false
    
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
                
                
                Text("Test Recorder")
                Button(action: {
                    if vm.isRecording == true {
                        vm.stopRecording()
                    }
                    vm.fetchAllRecording()
                    showingList.toggle()
                }) {
                    Image(systemName: "list.bullet")
                        .foregroundColor(.black)
                        .font(.system(size: 20, weight: .bold))
                }.sheet(isPresented: $showingList, content: {
                    recordingListView()
                })
            
                
                ZStack{
                    Image("back")
                                .resizable()
                                .scaledToFill()
                                .edgesIgnoringSafeArea(.all)
                                
                    VStack{
                        HStack{
                            Button(action: {
                                showingAlert = true
                            }) {
                                Image(systemName: "info.circle.fill")
                                    .foregroundColor(.white)
                                    .font(.system(size: 20, weight: .bold))
                            }.alert(isPresented: $showingAlert) {
                                Alert(title: Text("Hi There !"), message: Text("Use CO-Voice to Learn the code and Implementations . Enjoy the Code and ask me anything on my socials media"), dismissButton: .default(Text("Got it")))
                            }
                            
                            Spacer()
                            
                            
                        }
                        
                        Spacer()
                        
                        if vm.isRecording {
                            
                            VStack(alignment : .leading , spacing : -5){
                                HStack (spacing : 3) {
                                    Image(systemName: vm.isRecording && vm.toggleColor ? "circle.fill" : "circle")
                                        .font(.system(size:10))
                                        .foregroundColor(.red)
                                    Text("Rec")
                                }
                                Text(vm.timer)
                                    .font(.system(size:60))
                                    .foregroundColor(.white)
                            }
                            
                        } else {
                            VStack{
                                Text("Press the Recording Button below")
                                    .foregroundColor(.white)
                                    .fontWeight(.bold)
                                Text("and Stop when its done")
                                    .foregroundColor(.white)
                                    .fontWeight(.bold)
                            }.frame(width: 300, height: 100, alignment: .center)
                            
                            
                        }
                        
                        Spacer()
                        Spacer()
                        
                        ZStack {
                            
                            Circle()
                                .frame(width: 70, height: 70)
                                .foregroundColor(Color(#colorLiteral(red: 0.4157493109, green: 0.8572631, blue: 0.9686274529, alpha: 0.4940355314)))
                                .scaleEffect(effect2 ? 1 : 0.8)
                                .animation(Animation.easeInOut(duration: 0.5).repeatForever(autoreverses: true).speed(1))
                                .onAppear(){
                                    self.effect2.toggle()
                                }
                            
                            Circle()
                                .frame(width: 50, height: 50)
                                .foregroundColor(Color(#colorLiteral(red: 0.2392156869, green: 0.6745098233, blue: 0.9686274529, alpha: 1)))
                                .scaleEffect(effect2 ? 1 : 1.5)
                                .animation(Animation.easeInOut(duration: 0.5).repeatForever(autoreverses: true).speed(2))
                                .onAppear(){
                                    self.effect1.toggle()
                                }
                            Image(systemName: vm.isRecording ? "stop.circle.fill" : "mic.circle.fill")
                                .foregroundColor(.white)
                                .font(.system(size: 45))
                                .onTapGesture {
                                    if vm.isRecording == true {
                                        vm.stopRecording()
                                    } else {
                                        vm.startRecording()
                                        
                                    }
                                }
                        }
                        Spacer()
                    }
                    .padding(.leading,25)
                    .padding(.trailing,25)
                    .padding(.top , 70)
                    
                    Circle()
                        .frame(width: 230, height: 230)
                        .foregroundColor(Color(#colorLiteral(red: 0.4157493109, green: 0.8572631, blue: 0.9686274529, alpha: 0.4940355314)))
                        .scaleEffect(effect2 ? 1 : 0.8)
                        .animation(Animation.easeInOut(duration: 0.5).repeatForever(autoreverses: true).speed(0.5))
                        .offset(x: 160, y: 400)
                    
                    Circle()
                        .frame(width: 230, height: 230)
                        .foregroundColor(Color(#colorLiteral(red: 0.4157493109, green: 0.8572631, blue: 0.9686274529, alpha: 0.4940355314)))
                        .scaleEffect(effect2 ? 1 : 0.8)
                        .animation(Animation.easeInOut(duration: 0.5).repeatForever(autoreverses: true).speed(1))
                        .offset(x: 110, y: 400)
                    
                }
                Text("End Recorder")
                
                
                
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
    
    class VoiceViewModel : NSObject, ObservableObject , AVAudioPlayerDelegate{
        
        var audioRecorder : AVAudioRecorder!
        var audioPlayer : AVAudioPlayer!
        
        var indexOfPlayer = 0
        
        @Published var isRecording : Bool = false
        
        @Published var recordingsList = [Recording]()
        
        @Published var countSec = 0
        @Published var timerCount : Timer?
        @Published var blinkingCount : Timer?
        @Published var timer : String = "0:00"
        @Published var toggleColor : Bool = false
        
        
        var playingURL : URL?
        
        override init(){
            super.init()
            
            fetchAllRecording()
            
        }
        
        func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
           
            for i in 0..<recordingsList.count {
                if recordingsList[i].fileURL == playingURL {
                    recordingsList[i].isPlaying = false
                }
            }
        }
        
      
        
        func startRecording() {
            
            let recordingSession = AVAudioSession.sharedInstance()
            do {
                try recordingSession.setCategory(.playAndRecord, mode: .default)
                try recordingSession.setActive(true)
            } catch {
                print("Cannot setup the Recording")
            }
            
            let path = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            let fileName = path.appendingPathComponent("Test.m4a")
            
            
            
            let settings = [
                AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
                AVSampleRateKey: 12000,
                AVNumberOfChannelsKey: 1,
                AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
            ]
            
            
            do {
                audioRecorder = try AVAudioRecorder(url: fileName, settings: settings)
                audioRecorder.prepareToRecord()
                audioRecorder.record()
                isRecording = true
                
                timerCount = Timer.scheduledTimer(withTimeInterval: 1, repeats: true, block: { (value) in
                    self.countSec += 1
                    //self.timer = self.covertSecToMinAndHour(seconds: self.countSec)
                })
                blinkColor()
                
            } catch {
                print("Failed to Setup the Recording")
            }
        }
        
        
        func stopRecording(){
            
            audioRecorder.stop()
            
            isRecording = false
            
            self.countSec = 0
            
            timerCount!.invalidate()
            blinkingCount!.invalidate()
            
        }
        
        
        func fetchAllRecording(){
            
            let path = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            let directoryContents = try! FileManager.default.contentsOfDirectory(at: path, includingPropertiesForKeys: nil)

            for i in directoryContents {
                recordingsList.append(Recording(fileURL : i, createdAt:getFileDate(for: i), isPlaying: false))
            }
            
            recordingsList.sort(by: { $0.createdAt.compare($1.createdAt) == .orderedDescending})
            
        }
        
        
        func startPlaying(url : URL) {
            
            playingURL = url
            
            let playSession = AVAudioSession.sharedInstance()
            
            do {
                try playSession.overrideOutputAudioPort(AVAudioSession.PortOverride.speaker)
            } catch {
                print("Playing failed in Device")
            }
            
            do {
                audioPlayer = try AVAudioPlayer(contentsOf: url)
                audioPlayer.delegate = self
                audioPlayer.prepareToPlay()
                audioPlayer.play()
                
                for i in 0..<recordingsList.count {
                    if recordingsList[i].fileURL == url {
                        recordingsList[i].isPlaying = true
                    }
                }
                
            } catch {
                print("Playing Failed")
            }
            
            
        }
        
        func stopPlaying(url : URL) {
            
            audioPlayer.stop()
            
            for i in 0..<recordingsList.count {
                if recordingsList[i].fileURL == url {
                    recordingsList[i].isPlaying = false
                }
            }
        }
        
     
        func deleteRecording(url : URL) {
            
            do {
                try FileManager.default.removeItem(at: url)
            } catch {
                print("Can't delete")
            }
            
            for i in 0..<recordingsList.count {
                
                if recordingsList[i].fileURL == url {
                    if recordingsList[i].isPlaying == true{
                        stopPlaying(url: recordingsList[i].fileURL)
                    }
                    recordingsList.remove(at: i)
                    
                    break
                }
            }
        }
        
        func blinkColor() {
            
            blinkingCount = Timer.scheduledTimer(withTimeInterval: 0.3, repeats: true, block: { (value) in
                self.toggleColor.toggle()
            })
            
        }
        
        
        func getFileDate(for file: URL) -> Date {
            if let attributes = try? FileManager.default.attributesOfItem(atPath: file.path) as [FileAttributeKey: Any],
                let creationDate = attributes[FileAttributeKey.creationDate] as? Date {
                return creationDate
            } else {
                return Date()
            }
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

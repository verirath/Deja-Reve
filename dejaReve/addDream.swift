import SwiftUI

struct AddDream: View {

    @Environment (\.dismiss) var dismiss
    
    @State private var dreamDate: Date = Date()
    @State private var title = ""
    @State private var descr = ""
    @State private var mood = "Sad"
    @State private var showDocumentCamera = false
    @State private var scannedImages = [UIImage]()


    let onSaveDream: (Dream) -> Void

    var body: some View {
        NavigationView{
            Form {
                VStack {
                            Button("Scan Documents") {
                                showDocumentCamera = true
                            }

                            // Display scanned images
                            ForEach(scannedImages, id: \.self) { image in
                                Image(uiImage: image)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                            }
                        }
                .sheet(isPresented: $showDocumentCamera) {
                                   DocumentCameraView { scan in
                                       for pageIndex in 0..<scan.pageCount {
                                           let image = scan.imageOfPage(at: pageIndex)
                                           scannedImages.append(image)
                                       }
                                   }
                               }
                DatePicker(selection: $dreamDate, displayedComponents: .date) {
                    Text("Dream Date")

                }
                TextField("Title", text: $title)
                TextField("Description", text: $descr)
                Menu{
                    Button("Sad", action: {mood = "Sad"})
                    Button("Happy", action: {mood = "Happy"})
                    Button("Neutral", action: {mood = "Neutral"})
                    Button("Nightmare", action: {mood = "Nightmare"})
                }label: {
                    Text(mood)//Label(mood, systemImage: "arrow.down.line.alt")
                }
                Button {
                    onSaveDream(Dream(timestamp: dreamDate, title: title, descr: descr, mood: mood))
                    dismiss()
                }
            label: {
                Text("Add")
            }
            }
            .navigationTitle("New Dream")
          
        }
    }
}

#Preview {
    AddDream(onSaveDream: {dream in print(dream)})
}

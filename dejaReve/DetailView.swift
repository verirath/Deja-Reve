//
//  DetailView.swift
//  dejaReve
//
//  Created by Verena Rath on 18.01.24.
//

import SwiftUI

struct DetailView: View {
    
    @Bindable var dream: Dream
    
    @State var editing = false
    
    var body: some View {
        NavigationView{
            if(editing) {
                VStack{
                    Image("Clouds")
                        .clipShape(/*@START_MENU_TOKEN@*/Circle()/*@END_MENU_TOKEN@*/)
                    Form{
                        TextField("Title", text: $dream.title)
                        DatePicker(selection: $dream.timestamp, displayedComponents: .date) {
                            Text("Dream Date")
                        }
                        TextField("Description:", text: $dream.descr)
                        //                        TextField("Description", text: $descr, axis: .vertical)
                        //                            .modifier(TextFieldCameraButton(text: $descr, action: {
                        //                                showDocumentCamera = true
                        //                            }))
                        Picker("Mood", selection: $dream.mood ) {
                            ForEach(Mood.allCases) { mood in
                                Text(mood.rawValue.capitalized)
                            }
                        }
                    }
                }
            } else {
                VStack {
                    GroupBox {
                        Text(dream.title)
                        Text(dream.timestamp, style: .date)
                        //TextField("Description", text: dream.de, axis: .vertical).disabled(/*@START_MENU_TOKEN@*/true/*@END_MENU_TOKEN@*/)
                        Text(dream.mood.rawValue)
                    }
                }
            }
            
        } .toolbar{
            ToolbarItem{
                Button(action: {
                    editing = !editing
                }, label: {
                    if editing {
                        Image(systemName: "checkmark")
                    } else {
                        Image(systemName: "pencil")
                    }
                    
                })
            }
        }.background(
            Image("Stars")
                .resizable()
                .scaledToFill()
                .edgesIgnoringSafeArea(.all)
                .opacity(0.8)
            
        )
    }
}
//
struct DetailView_Previews: PreviewProvider {
    @State static var mockDream = Dream(timestamp: Date() , title: "Sample Dream", descr: "This is a dream description.", mood: .Happy)
    
    static var previews: some View {
        DetailView(dream: mockDream)
    }
}

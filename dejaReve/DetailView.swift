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
                VStack (spacing: 40){
                    HStack{
                        Text(dream.title)
                            .font(.system(size: 20, weight: .bold, design: .rounded))
                            .foregroundColor(.purple)
                            .padding(.top)
                            .shadow(
                                color: Color.primary.opacity(0.3),
                                radius: 3,
                                x: 0,
                                y: 2)
                        Image(systemName: "moon.stars.fill")
                            .font(.system(size: 20, weight: .bold, design: .rounded))
                            .foregroundColor(.pink)
                            .padding(.top)
                            .shadow(
                                color: Color.primary.opacity(0.3),
                                radius: 3,
                                x: 0,
                                y: 2)
                    }
                    
                    VStack{
                        Section{
                            Text("The date of the dream was the")
                            Text(dream.timestamp, style: .date)
                        }
                    }
                    .listRowBackground(Color.clear)
                    .padding()
                    .background(.ultraThinMaterial)
                    .mask {
                        RoundedRectangle(cornerRadius: 20)
                    }
                    
                    VStack{
                        Section{
                            Text("The mood of your dream was")
                            Text(dream.mood.rawValue)
                        }
                    }
                    .listRowBackground(Color.clear)
                    .padding()
                    .background(.ultraThinMaterial)
                    .mask {
                        RoundedRectangle(cornerRadius: 20)
                    }
                    
                    VStack{
                        Section{
                            Text("This was the content of your dream")
                            TextEditor(text: $dream.descr)
                                .disabled(true)
                                .scrollContentBackground(.hidden)
                        }
                    
                    }

                    .listRowBackground(Color.clear)
                    .padding()
                    .background(.ultraThinMaterial)
                    .mask {
                        RoundedRectangle(cornerRadius: 20)
                    }
                    
                }
                .padding(.top, 100)
                .padding(.leading, 20)
                .padding(.trailing, 20)
            }
            
        }
        .toolbar{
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
        }
    }
}
//
struct DetailView_Previews: PreviewProvider {
    @State static var mockDream = Dream(timestamp: Date() , title: "Sample Dream", descr: "This is a dream descrasdfkasldfj;adskjfalksdjfalksdjfaklsdfjalksfjalksdjfaklsdfjaklsdfjalksdfjalskdjfalksdfjalksdfj", mood: .Happy)
    
    static var previews: some View {
        DetailView(dream: mockDream)
    }
}

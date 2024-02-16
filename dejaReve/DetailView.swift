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
                    Form{
                        VStack{
                            Section{
                                Text("Edit the title of the dream")
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    .shadow(
                                        color: Color.primary.opacity(0.3),
                                        radius: 3,
                                        x: 0,
                                        y: 2)
                                
                                TextField("Title", text: $dream.title)
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    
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
                                Text("Edit the date of the dream")
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    .shadow(
                                        color: Color.primary.opacity(0.3),
                                        radius: 3,
                                        x: 0,
                                        y: 2)
                                
                                DatePicker(selection: $dream.timestamp, displayedComponents: .date) {
                                    Text("Dream Date")
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        
                                }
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
                                Text("Change the description of the dream")
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    .shadow(
                                        color: Color.primary.opacity(0.3),
                                        radius: 3,
                                        x: 0,
                                        y: 2)
                                
                                TextField("Description:", text: $dream.descr)
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                           
                            }
                        }
                        .listRowBackground(Color.clear)
                        .padding()
                        .background(.ultraThinMaterial)
                        .mask {
                            RoundedRectangle(cornerRadius: 20)
                        }
                        
                        HStack{
                            Section{
                                Text("Change the mood of the dream")
                                    .font(.system(size: 20, weight: .bold, design: .rounded))
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    .shadow(
                                        color: Color.primary.opacity(0.3),
                                        radius: 3,
                                        x: 0,
                                        y: 2)
                                
                                Picker("", selection: $dream.mood ) {
                                    ForEach(Mood.allCases) { mood in
                                        Text(mood.rawValue.capitalized)
                                    }
                                }.font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    
                            }
                            
                        } .listRowBackground(Color.clear)
                            .padding()
                            .background(.ultraThinMaterial)
                            .mask {
                                RoundedRectangle(cornerRadius: 20)
                            }
                    }
                }
                }else {
                VStack (spacing: 40){
                    HStack{
                        Text(dream.title)
                            .font(.system(size: 20, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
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
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .shadow(
                                    color: Color.primary.opacity(0.3),
                                    radius: 3,
                                    x: 0,
                                    y: 2)
                            
                            Text(dream.timestamp, style: .date)
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                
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
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .shadow(
                                    color: Color.primary.opacity(0.3),
                                    radius: 3,
                                    x: 0,
                                    y: 2)
                            
                            Text(dream.mood.rawValue)
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                               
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
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .shadow(
                                    color: Color.primary.opacity(0.3),
                                    radius: 3,
                                    x: 0,
                                    y: 2)
                            TextEditor(text: $dream.descr)
                                .frame(minHeight: 0, maxHeight: 150, alignment: .leading)
                                .disabled(true)
                                .scrollContentBackground(.hidden)
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                               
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
        }.background(
            Image("Stars")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .opacity(0.8)
        )
        
    }
}
//
struct DetailView_Previews: PreviewProvider {
    @State static var mockDream = Dream(timestamp: Date() , title: "Sample Dream", descr: "This is a dream descrasdfkasldfj;adskjfalksdjfalksdjfaklsdfjalksfjalksdjfaklsdfjaklsdfjalksdfjalskdjfalksdfjalksdfj", mood: .Happy)
    
    static var previews: some View {
        DetailView(dream: mockDream)
    }
}

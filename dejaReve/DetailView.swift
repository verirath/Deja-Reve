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
       
            ZStack{
                GeometryReader {geometry in
                    Image("Stars")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .edgesIgnoringSafeArea(.all)
                        .opacity(0.7)
                }
                ScrollView(.vertical, showsIndicators: false) {
                    if (editing) {
                        VStack(spacing: 20){
                            
                            VStack(alignment: .leading) {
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
                                    Text("Change the date of your dream")
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .shadow(
                                            color: Color.primary.opacity(0.3),
                                            radius: 3,
                                            x: 0,
                                            y: 2)
                                    DatePicker(selection: $dream.timestamp, displayedComponents: .date) {}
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
                                    Text("Change the description of your dream")
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .shadow(
                                            color: Color.primary.opacity(0.3),
                                            radius: 3,
                                            x: 0,
                                            y: 2)
                                    
                                    TextField("Description", text: $dream.descr, axis: .vertical)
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
                                    Text("Which mood did your dream have?")
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .shadow(
                                            color: Color.primary.opacity(0.3),
                                            radius: 3,
                                            x: 0,
                                            y: 2)
                                    Picker("",selection: $dream.mood ) {
                                        ForEach(Mood.allCases) { mood in
                                            Text(mood.rawValue.capitalized)
                                            
                                        }
                                    }
                                    .pickerStyle(.wheel)
                                    .frame(minHeight: 100, maxHeight:150)
                                }
                            
                                }
                                .padding(.top, 20)
                                .padding(.bottom, 10)
                                .padding(.leading, 30)
                                .padding(.trailing, 50)
                          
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
                    }
                    else {
                        
                        VStack (spacing: 40){
                            HStack{
                                Text(dream.title)
                                    .font(.system(size: 25, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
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
                                    TextField("Description", text:$dream.descr, axis: .vertical)
                                        .lineLimit(1...40)
                                        .frame(minWidth: 200, maxWidth: 300, minHeight: 20, maxHeight: 100)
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
                    }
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

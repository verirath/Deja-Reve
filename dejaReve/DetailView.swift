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
                        .opacity(0.8)
                }
                ScrollView(.vertical, showsIndicators: false) {
                    if (editing) {
                        VStack(spacing: 20){
                            
                            VStack(alignment: .leading) {
                                Section{
                                    Text(LocalizedStringKey("detailViewEditTitle"))
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .shadow(
                                            color: Color.primary.opacity(0.3),
                                            radius: 3,
                                            x: 0,
                                            y: 2)
                                    TextField(LocalizedStringKey("titlePlaceholder"), text: $dream.title)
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
                                    Text(LocalizedStringKey("detailViewEditDate"))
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
                                    Text(LocalizedStringKey("detailViewEditDescription"))
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .shadow(
                                            color: Color.primary.opacity(0.3),
                                            radius: 3,
                                            x: 0,
                                            y: 2)
                                    
                                    TextField(LocalizedStringKey("descriptionPlaceholder"), text: $dream.descr, axis: .vertical)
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
                                    Text(LocalizedStringKey("detailViewEditMood"))
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .shadow(
                                            color: Color.primary.opacity(0.3),
                                            radius: 3,
                                            x: 0,
                                            y: 2)
                                    Picker("",selection: $dream.mood ) {
                                        ForEach(Mood.allCases) { mood in
                                            Text(mood.localized )
                                            
                                        }
                                    }
                                    .pickerStyle(.wheel)
                                    .frame(minHeight: 100, maxHeight:150)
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
                            
                            VStack (alignment: .leading){
                                Section{
                                    Text(LocalizedStringKey("detailViewEditConnection"))
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .shadow(
                                            color: Color.primary.opacity(0.3),
                                            radius: 3,
                                            x: 0,
                                            y: 2)
                                    Picker("",selection: $dream.connection ) {
                                        ForEach(Connection.allCases) { connection in
                                            Text(connection.localized )
                                            
                                        }
                                    }
                                    .pickerStyle(.wheel)
                                    .frame(minHeight: 100, maxHeight:150)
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
                            
                            
                            VStack(alignment: .leading) {
                                Section{
                                    Text(LocalizedStringKey("detailViewEditComment"))
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .shadow(
                                            color: Color.primary.opacity(0.3),
                                            radius: 3,
                                            x: 0,
                                            y: 2)
                                    
                                    TextField(LocalizedStringKey("descriptionPlaceholder"), text: $dream.comments, axis: .vertical)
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
                                    Text(LocalizedStringKey("detailViewShowDate"))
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
                                    Text(LocalizedStringKey("detailViewShowMood"))
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .shadow(
                                            color: Color.primary.opacity(0.3),
                                            radius: 3,
                                            x: 0,
                                            y: 2)
                                    
                                    Text(dream.mood.localized)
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
                                    Text(LocalizedStringKey("detailViewShowConnection"))
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .shadow(
                                            color: Color.primary.opacity(0.3),
                                            radius: 3,
                                            x: 0,
                                            y: 2)
                                    
                                    Text(dream.connection.localized)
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
                                    Text(LocalizedStringKey("detailViewShowDescription"))
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .shadow(
                                            color: Color.primary.opacity(0.3),
                                            radius: 3,
                                            x: 0,
                                            y: 2)
                                    ScrollView(.vertical, showsIndicators: true) {
                                                Text(dream.descr)
                                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                                    .foregroundColor(.white)
                                                    .frame(minWidth: 200, maxWidth: 300, alignment: .leading)
                                                    .padding()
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
                                    Text(LocalizedStringKey("detailViewShowComment"))
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .shadow(
                                            color: Color.primary.opacity(0.3),
                                            radius: 3,
                                            x: 0,
                                            y: 2)
                                    ScrollView(.vertical, showsIndicators: true) {
                                                Text(dream.comments)
                                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                                    .foregroundColor(.white)
                                                    .frame(minWidth: 200, maxWidth: 300, alignment: .leading)
                                                    .padding()
                                            }
                                    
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
                            .foregroundColor(.white)
                            .font(.system(size: 20))
                    } else {
                        Image(systemName: "pencil")
                            .foregroundColor(.white)
                            .font(.system(size: 20))
                    }
                    
                })
                
            }
        }
        
    }
}


//
struct DetailView_Previews: PreviewProvider {
    @State static var mockDream = Dream(timestamp: Date() , title: "Sample Dream", descr: "This is a dream descrasdfkasldfj;adskjfalksdjfalksdjfaklsdfjalksfjalksdjfaklsdfjaklsdfjalksdfjalskdjfalksdfjalksdfj", mood: .Happy, connection: .None, comments: "")
    
    static var previews: some View {
        DetailView(dream: mockDream)
    }
}

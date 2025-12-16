//
//  ContentView.swift
//  Inspirational quote
//
//  Created by gabrielle on 12/15/25.
//

import SwiftUI
struct ContentView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                VStack {
                    
                    Text ("What are you feeling?")
                        .font(Font.custom("Bodoni 72 Oldstyle", size: 40))
                    Image(systemName: "camera.macro")
                        .font(Font.custom("Bodoni 72 Oldstyle", size: 80))
                        .padding()
                        .foregroundStyle(.black)
                    HStack {
                        NavigationLink(destination: SadView()) {
                            Text("Sad")
                                .frame(width: 100)
                                .font(Font.custom("Bodoni 72 Oldstyle", size: 40))
                                .padding()
                                .background(Color(.yelloww))
                                .foregroundStyle(.black)
                                .clipShape(RoundedRectangle(cornerRadius:10))
                        }
                        .simultaneousGesture(TapGesture().onEnded { withAnimation(.none) {} })
                        NavigationLink(destination:AngryView()) {
                            Text("Angry")
                                .frame(width: 99)
                                .font(Font.custom("Bodoni 72 Oldstyle", size: 40))
                                .padding()
                                .background(Color(.yelloww))
                                .foregroundStyle(.black)
                                .clipShape(RoundedRectangle(cornerRadius:10))
                        }
                        .simultaneousGesture(TapGesture().onEnded { withAnimation(.none) {} })
                    }
                    HStack {
                    NavigationLink(destination: HappyView()) {
                        Text("Happy")
                            .frame(width: 100)
                            .font(Font.custom("Bodoni 72 Oldstyle", size: 40))
                            .padding()
                            .background(Color(.yelloww))
                            .foregroundStyle(.black)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                    .simultaneousGesture(TapGesture().onEnded { withAnimation(.none) {} })
                    NavigationLink(destination: AnxiousView()) {
                        Text("Anxious")
                            .frame(width: 130)
                            .font(Font.custom("Bodoni 72 Oldstyle", size: 40))
                            .padding()
                            .background(Color(.yelloww))
                            .foregroundStyle(.black)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                    .simultaneousGesture(TapGesture().onEnded { withAnimation(.none) {} })
                }
                    HStack {
                        NavigationLink(destination: FearView()) {
                            Text("Fear")
                                .frame(width: 100)
                                .font(Font.custom("Bodoni 72 Oldstyle", size: 40))
                                .padding()
                                .background(Color(.yelloww))
                                .foregroundStyle(.black)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                        .simultaneousGesture(TapGesture().onEnded { withAnimation(.none) {} })
                        NavigationLink(destination: ShameView()) {
                            Text("Shame")
                                .frame(width: 125)
                                .font(Font.custom("Bodoni 72 Oldstyle", size: 40))
                                .padding()
                                .background(Color(.yelloww))
                                .foregroundStyle(.black)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                        .simultaneousGesture(TapGesture().onEnded { withAnimation(.none) {} })
                    }
                        Spacer()
                    }
                    .padding()
                }
                .navigationViewStyle(.stack)
            }
        }
    }
    
#Preview {
    ContentView()
}

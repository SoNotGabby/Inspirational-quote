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
                Color("Background").ignoresSafeArea(.all)
                VStack {
                    Text("Inspired")
                    Text ("What are you feeling?")
                    NavigationLink(destination: SadView()) {
                        Text("Sad")
                            .frame(width: 100)
                            .font(Font.custom("Bodani 72 Oldstyle", size: 45))
                            .padding()
                            .background(Color(.pink))
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius:10))
                    }
                    .simultaneousGesture(TapGesture().onEnded { withAnimation(.none) {} })
                    NavigationLink(destination:AngryView()) {
                        Text("Angry")
                            .frame(width: 99)
                            .font(Font.custom("Bodani 72 Oldstyle", size: 40))
                            .padding()
                            .background(Color(.pink))
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius:10))
                    }
                    .simultaneousGesture(TapGesture().onEnded { withAnimation(.none) {} })
                    NavigationLink(destination: AngryView()) {
                                            Text("Happy")
                                                .frame(width: 100)
                                                .font(Font.custom("Bodoni 72 Oldstyle", size: 40))
                                                .padding()
                                                .background(Color(.pink))
                                                .foregroundStyle(.white)
                                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                        }
                                        .simultaneousGesture(TapGesture().onEnded { withAnimation(.none) {} })
                    NavigationLink(destination: AnxiousView()) {
                                           Text("Anxious")
                                               .frame(width: 100)
                                               .font(Font.custom("Bodoni 72 Oldstyle", size: 40))
                                               .padding()
                                               .background(Color(.pink))
                                               .foregroundStyle(.white)
                                               .clipShape(RoundedRectangle(cornerRadius: 10))
                                       }
                                       .simultaneousGesture(TapGesture().onEnded { withAnimation(.none) {} })
                    NavigationLink(destination: FearView()) {
                                            Text("Fear")
                                                .frame(width: 100)
                                                .font(Font.custom("Bodoni 72 Oldstyle", size: 40))
                                                .padding()
                                                .background(Color(.pink))
                                                .foregroundStyle(.white)
                                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                        }
                                        .simultaneousGesture(TapGesture().onEnded { withAnimation(.none) {} })
                    NavigationLink(destination: ShameView()) {
                                            Text("Shame")
                                                .frame(width: 100)
                                                .font(Font.custom("Bodoni 72 Oldstyle", size: 40))
                                                .padding()
                                                .background(Color(.pink))
                                                .foregroundStyle(.white)
                                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                        }
                                        .simultaneousGesture(TapGesture().onEnded { withAnimation(.none) {} })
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

//
//  ContentView.swift
//  Inspirational quote
//
//  Created by gabrielle on 12/15/25.
//

import SwiftUI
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
            }
            }
        }
    }
}

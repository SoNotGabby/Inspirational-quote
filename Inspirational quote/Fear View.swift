//
//  Fear View.swift
//  Inspirational quote
//
//  Created by gabrielle on 12/15/25.
//

import SwiftUI

struct FearView: View {
    @Environment(\.dismiss) var dismiss // back button
    @State private var
    showBibleVerses = true
    @State private var
    currentQuote = ""
    //regular quotes
    let regularQuotes = [
        "“You are braver than the fear telling you to stop.”",
        "Fear doesn’t mean you’re weak—it means you’re about to grow.",
        "Even in fear, take one small step forward. That is courage.",
        "Fear may be loud, but it doesn’t get to decide who you become.",
        "Fear shows up when something matters—it doesn’t mean you can’t handle it",
        "Courage can be quiet and still count"
    ]
    //Bible verses
    let bibleQuotes = [
        "For God has not given us a spirit of fear, but of power, love, and a sound mind — 2 Timothy 1:7",
        "When I am afraid, I put my trust in You — Psalm 56:3",
        "Be strong and courageous. Do not be afraid… for the Lord your God is with you wherever you go — Joshua 1:9",
        "The Lord is my light and my salvation—whom shall I fear? — Psalm 27:1",
        "Do not fear, for I am with you; do not be dismayed, for I am your God. — Isaiah 41:10",
        "Even though I walk through the darkest valley, I will fear no evil, for You are with me. — Psalm 23:4"
    ]
    var body: some View {
        VStack(spacing: 25) {
            
            Text(currentQuote)
                .font(Font.custom("Bodoni 72 Oldstyle", size: 35))
                .multilineTextAlignment(.center)
                .padding()
            Toggle("Include Bible verses", isOn: $showBibleVerses)
                .padding(.horizontal)
                .font(Font.custom("Bodoni 72 Oldstyle", size: 27))
            
            Button("New Quote"){
                getRandomQuote()
            }
            .frame(width: 145)
            .font(Font.custom("Bodoni 72 Oldstyle", size: 30))
            .padding()
            .background(Color(.yelloww))
            .foregroundStyle(.black)
            .clipShape(RoundedRectangle(cornerRadius:10))
            .padding()
            // back button
            .navigationBarTitleDisplayMode( .inline )
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        HStack(spacing: 4) {
                        }
                        Image(systemName: "chevron.left")
                        Text("Back")
                    }
                }
            }
        }
        .onAppear {
            getRandomQuote()
        }
        .onChange(of:showBibleVerses){
            getRandomQuote()
        }
    }
        func getRandomQuote(){
            let quotes = showBibleVerses ? bibleQuotes + regularQuotes : regularQuotes
            
            currentQuote = quotes.randomElement() ?? ""
        }
    }
    #Preview {
        FearView()
    }

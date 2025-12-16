//
//  Anxious View.swift
//  Inspirational quote
//
//  Created by gabrielle on 12/15/25.
//

import SwiftUI

struct AnxiousView: View {
    @Environment(\.dismiss) var dismiss // back button
    @State private var
    showBibleVerses = true
    @State private var
    currentQuote = ""
    //regular quotes
    let regularQuotes = [
        "Peace begins when fear is released",
        "You are not carrying this alone.",
        "Calm follows trust.",
        "This feeling will pass, even if it doesn’t feel like it right now.",
        "You are safe in this moment, even if your thoughts say otherwise",
        "Breathe—nothing needs to be solved all at once"
    ]
    //Bible verses
    let bibleQuotes = [
        "Cast all your anxiety on Him because He cares for you. — 1 Peter 5:7",
        "Do not be anxious about anything… and the peace of God will guard your hearts. — Philippians 4:6–7",
        "When I am afraid, I put my trust in You. — Psalm 56:3",
        "Peace I leave with you… Do not let your hearts be troubled. — John 14:27",
        "he Lord is near to all who call on Him. — Psalm 145:18",
        "Be still, and know that I am God. — Psalm 46:10"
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
        AnxiousView()
    }

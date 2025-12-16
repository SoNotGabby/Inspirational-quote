//
//  AngryView.swift
//  Inspirational quote
//
//  Created by gabrielle on 12/15/25.
//

import SwiftUI

struct AngryView: View {
    @Environment(\.dismiss) var dismiss // back button
    @State private var
    showBibleVerses = true
    @State private var
    currentQuote = ""
    //regular quotes
    let regularQuotes = [
        "Pause before reacting.",
        "Anger is a signal, not a solution.",
        "Choose peace over control.",
        "Let go so healing can begin.",
        "Your anger is valid, but it doesn’t have to control you",
        "Strong feelings don’t make you a bad person"
    ]
    //Bible verses
    let bibleQuotes = [
        "Everyone should be quick to listen, slow to speak, and slow to become angry. — James 1:19",
        "In your anger do not sin. — Ephesians 4:26",
        "A gentle answer turns away wrath. — Proverbs 15:1",
        "Refrain from anger and turn from wrath. — Psalm 37:8",
        "A gentle answer turns away wrath, but a harsh word stirs up anger. — Proverbs 15:1",
        "The Lord is compassionate and gracious, slow to anger. — Psalm 103:8"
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
        AngryView()
    }

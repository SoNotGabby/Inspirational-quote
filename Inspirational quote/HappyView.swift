//
//  HappyView.swift
//  Inspirational quote
//
//  Created by gabrielle on 12/15/25.
//

import SwiftUI

struct HappyView: View {
    @Environment(\.dismiss) var dismiss // back button
    @State private var
    showBibleVerses = true
    @State private var
    currentQuote = ""
    //regular quotes
    let regularQuotes = [
        "Joy is a gift meant to be shared.",
        "Happiness grows when gratitude leads.",
        "True joy comes from knowing you are loved.",
        "Joy is strength, not weakness.",
        "Let yourself enjoy the good moments without questioning them.",
        "Happiness doesn’t have to be loud to be real."
    ]
    //Bible verses
    let bibleQuotes = [
        "This is the day the Lord has made; let us rejoice and be glad in it. — Psalm 118:24",
        "Give thanks to the Lord, for He is good. — Psalm 107:1",
        "May the God of hope fill you with all joy and peace as you trust in Him. — Romans 15:13",
        "The joy of the Lord is your strength. — Nehemiah 8:10",
        "Every good and perfect gift is from above.— James 1:17",
        "A joyful heart is good medicine. — Proverbs 17:22"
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
        HappyView()
    }

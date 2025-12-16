//
//  Shame View.swift
//  Inspirational quote
//
//  Created by gabrielle on 12/15/25.
//

import SwiftUI

struct ShameView: View {
    @Environment(\.dismiss) var dismiss // back button
    @State private var
    showBibleVerses = true
    @State private var
    currentQuote = ""
    //regular quotes
    let regularQuotes = [
        "Your past does not cancel your worth.",
        "Grace speaks louder than guilt.",
        "You are seen with compassion.",
        "You are allowed to grow beyond the moment you regret",
        "You are not the worst thing you’ve ever done.",
        "Healing begins when you stop punishing yourself."
    ]
    //Bible verses
    let bibleQuotes = [
        "Those who look to Him are radiant; their faces are never covered with shame. — Psalm 34:5",
        "There is now no condemnation for those who are in Christ Jesus. — Romans 8:1",
        "Instead of shame, you will receive a double portion. — Isaiah 61:7",
        "I will restore to you the years the locusts have eaten. — Joel 2:25",
        "If anyone is in Christ, they are a new creation. — 2 Corinthians 5:17",
        "Those who hope in the Lord will renew their strength. — Isaiah 40:31"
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
        ShameView()
    }


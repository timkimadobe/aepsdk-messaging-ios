//
//  ContentView.swift
//  MessagingDemoApptvOS
//
//  Created by Tim Kim on 12/17/24.
//

import AEPMessaging

import SwiftUI

struct SectionHeader: View {
    var title: String

    init(_ title: String) {
        self.title = title
    }

    var body: some View {
        Text(title)
            .font(.title)
            .fontWeight(.bold)
            .padding(.top)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

class HomePageCardCustomizer : ContentCardCustomizing {

    func customize(template: SmallImageTemplate) {
        // customize title
        template.title.font = .system(size: 16, weight: .bold)
        template.title.textColor = .black

        // customize body
        template.body?.textColor = .gray
        template.body?.font = .system(size: 13, weight: .regular)

        // customize stack structure
        template.textVStack.spacing = 10

        // customize buttons
        template.buttons?.first?.text.font = .system(size: 14)
        template.buttons?.first?.text.textColor = .white
        template.buttons?.first?.modifier = AEPViewModifier(ButtonModifier())

        // customize image
        template.image?.modifier = AEPViewModifier(ImageModifier())

        // customize rootView
        template.rootHStack.modifier = AEPViewModifier(RootHStackModifier())

    }


    struct ButtonModifier : ViewModifier {
        func body(content: Content) -> some View {
            content
                .background(Color.pink)
                .cornerRadius(10)
                .fontWeight(.semibold)
        }
    }

    struct ImageModifier : ViewModifier {
        func body(content: Content) -> some View {
            content
                .cornerRadius(10)
        }
    }

    struct RootHStackModifier : ViewModifier {
        func body(content: Content) -> some View {
            content
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.yellow)
                .cornerRadius(15)
        }
    }
}

struct HomeView: View {
    @State var savedCards: [ContentCardUI]?

    var body: some View {
        VStack {
            if let cards = savedCards {
                SectionHeader("Deals")
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack(spacing: 30) {
                        ForEach(cards) { card in
                            Button(action: {
                                print(card.id)
                                print(card.meta)
                            }) {
                                card.view
                            }
                        }
                    }
                }
            }
            Button(action: {
                let homepageSurface = Surface(path: "homepage")
                Messaging.updatePropositionsForSurfaces([homepageSurface])
            }) {
                Text("Update props")
            }
        }
        .padding()
        .onAppear {
            let homePageSurface = Surface(path: "homepage")
            Messaging.getContentCardsUI(for: homePageSurface, customizer: HomePageCardCustomizer()) { result in
                switch result {
                case .success(let cards):
                    savedCards = cards
                case .failure(let error):
                    print(error)
                }
            }
        }
    }
}

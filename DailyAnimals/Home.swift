//
//  Home.swift
//  DailyAnimals
//
//  Created by Ryan Ferguson on 4/15/26.
//

import SwiftUI

struct Home: View {
    @State private var cats: [Cat] = []
    @State private var dogs: [Dog] = []
    @State private var foxes: [Fox] = []
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 1.0, green: 0.95, blue: 0.88),
                        Color(red: 0.95, green: 0.90, blue: 1.0)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                Circle()
                    .fill(Color(red: 1.0, green: 0.85, blue: 0.75).opacity(0.4))
                    .frame(width: 250, height: 250)
                    .offset(x: -100, y: -250)
                    .blur(radius: 40)

                Circle()
                    .fill(Color(red: 0.75, green: 0.88, blue: 1.0).opacity(0.4))
                    .frame(width: 200, height: 200)
                    .offset(x: 130, y: 280)
                    .blur(radius: 40)

                VStack(spacing: 48) {
                    VStack(spacing: 6) {
                        Text("🐾")
                            .font(.system(size: 48))

                        Text("Daily Animals")
                            .font(.system(size: 36, weight: .heavy, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color(red: 0.6, green: 0.35, blue: 0.9),
                                             Color(red: 1.0, green: 0.55, blue: 0.35)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )

                        Text("")
                        Text("")
                        Text("")
                    }
                    .padding(.top, 90)

                    VStack(spacing: 20) {
                        AnimalNavButton(
                            emoji: "🐱",
                            label: "Cats",
                            subtitle: "Purrfect facts",
                            color1: Color(red: 1.0, green: 0.75, blue: 0.55),
                            color2: Color(red: 1.0, green: 0.55, blue: 0.65),
                            destination: CatMainView(cats: $cats)
                        )

                        AnimalNavButton(
                            emoji: "🐶",
                            label: "Dogs",
                            subtitle: "Good boy trivia",
                            color1: Color(red: 0.55, green: 0.80, blue: 1.0),
                            color2: Color(red: 0.55, green: 0.65, blue: 1.0),
                            destination: DogMainView(dogs: $dogs)
                        )

                        AnimalNavButton(
                            emoji: "🦊",
                            label: "Foxes",
                            subtitle: "Sly & clever tales",
                            color1: Color(red: 0.75, green: 0.90, blue: 0.65),
                            color2: Color(red: 0.45, green: 0.80, blue: 0.70),
                            destination: FoxMainView(foxes: $foxes)
                        )
                    }

                    Spacer()
                }
                .padding(.horizontal, 32)
            }
        }
    }
}

struct AnimalNavButton<Destination: View>: View {
    let emoji: String
    let label: String
    let subtitle: String
    let color1: Color
    let color2: Color
    let destination: Destination

    @State private var isPressed = false

    var body: some View {
        NavigationLink(destination: destination) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(.white.opacity(0.35))
                        .frame(width: 56, height: 56)
                    Text(emoji)
                        .font(.system(size: 30))
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(label)
                        .font(.system(size: 20, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                    Text(subtitle)
                        .font(.system(size: 13, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.85))
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white.opacity(0.8))
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(
                        LinearGradient(colors: [color1, color2],
                                       startPoint: .topLeading,
                                       endPoint: .bottomTrailing)
                    )
                    .shadow(color: color2.opacity(0.45), radius: 12, x: 0, y: 6)
            )
            .scaleEffect(isPressed ? 0.97 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isPressed)
        }
        .buttonStyle(.plain)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded { _ in isPressed = false }
        )
    }
}
#Preview {
    Home()
}

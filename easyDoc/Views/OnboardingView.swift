import SwiftUI

struct OnboardingPage: Identifiable {
    let id = UUID()
    let image: String
    let title: String
    let description: String
}

struct OnboardingView: View {
    @Binding var isOnboardingCompleted: Bool
    @State private var currentPage = 0
    
    let pages = [
        OnboardingPage(image: "heart.text.square.fill", title: "Your health, just a tap away", description: "Find the best doctors and specialists in your area."),
        OnboardingPage(image: "magnifyingglass.circle.fill", title: "Search, compare, and choose with confidence", description: "Read reviews and compare ratings."),
        OnboardingPage(image: "clock.fill", title: "Stay organized and in control", description: "Manage your appointments easily."),
        OnboardingPage(image: "star.fill", title: "Get started today", description: "Join our community of healthy users.")
    ]
    
    var body: some View {
        VStack {
            Spacer()
            
            TabView(selection: $currentPage) {
                ForEach(0..<pages.count, id: \.self) { index in
                    VStack(spacing: 20) {
                        Image(systemName: pages[index].image)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 250)
                            .foregroundColor(AppColors.primary)
                            .padding()
                        
                        Text(pages[index].title)
                            .font(.title2)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                        
                        Text(pages[index].description)
                            .font(.body)
                            .foregroundColor(AppColors.textSecondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .tag(index)
                }
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .automatic))
            .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .always))
            
            Button("Continue") {
                if currentPage < pages.count - 1 {
                    withAnimation {
                        currentPage += 1
                    }
                } else {
                    isOnboardingCompleted = true
                }
            }
            .buttonStyle(PrimaryButtonStyle())
            .padding()
            
            if currentPage < pages.count - 1 {
                Button("Skip") {
                    isOnboardingCompleted = true
                }
                .foregroundColor(AppColors.textSecondary)
                .padding(.bottom)
            }
        }
        .background(Color.white)
    }
}

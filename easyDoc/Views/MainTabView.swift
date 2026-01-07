import SwiftUI

struct MainTabView: View {
    @Binding var isAuthenticated: Bool

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }
            
            ScheduleView()
                .tabItem {
                    Label("Schedule", systemImage: "calendar")
                }
            
            ChatListView()
                .tabItem {
                    Label("Chat", systemImage: "message")
                }
            
            ProfileView(isAuthenticated: $isAuthenticated)
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
        }
        .accentColor(AppColors.primary)
    }
}

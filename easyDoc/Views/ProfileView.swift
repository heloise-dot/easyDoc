import SwiftUI

struct ProfileView: View {
    @Binding var isAuthenticated: Bool

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Profile Header
                    VStack {
                        AsyncImage(url: URL(string: "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80")) { image in
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                        } placeholder: {
                            Color.gray.opacity(0.3)
                        }
                        .frame(width: 100, height: 100)
                        .clipShape(Circle())
                        .shadow(radius: 5)
                        
                        Text("James Anderson")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Text("james.anderson@example.com")
                            .font(.body)
                            .foregroundColor(.gray)
                    }
                    .padding(.top)
                    
                    // Menu Options
                    VStack(spacing: 0) {
                        ProfileOptionRow(icon: "person.fill", title: "My Profile")
                        Divider()
                        ProfileOptionRow(icon: "bell.fill", title: "Notifications")
                        Divider()
                        ProfileOptionRow(icon: "creditcard.fill", title: "Payment Methods")
                        Divider()
                        ProfileOptionRow(icon: "lock.fill", title: "Privacy & Security")
                        Divider()
                        ProfileOptionRow(icon: "questionmark.circle.fill", title: "Help Center")
                        Divider()
                        ProfileOptionRow(icon: "gearshape.fill", title: "Settings")
                    }
                    .background(Color.white)
                    .cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.05), radius: 5)
                    .padding()
                    
                    Button(action: {
                        // Logout Action
                        withAnimation {
                            isAuthenticated = false
                        }
                    }) {
                        Text("Logout")
                            .foregroundColor(.red)
                            .fontWeight(.bold)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                }
            }
            .navigationTitle("Profile")
            .background(AppColors.secondary.opacity(0.3)) // Light bg
        }
    }
}

struct ProfileOptionRow: View {
    let icon: String
    let title: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(AppColors.primary)
                .frame(width: 30)
            Text(title)
                .font(.body)
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
                .font(.caption)
        }
        .padding()
    }
}

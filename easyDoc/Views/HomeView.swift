import SwiftUI

struct HomeView: View {
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // Header
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Hello,")
                                .font(.body)
                                .foregroundColor(AppColors.textSecondary)
                            Text("Hi James")
                                .font(.title)
                                .fontWeight(.bold)
                        }
                        Spacer()
                        Image(systemName: "bell.fill") // Notification icon
                            .foregroundColor(AppColors.textPrimary)
                    }
                    .padding(.horizontal)
                    
                    // Search Bar
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Search for doctors...", text: $searchText)
                    }
                    .padding()
                    .background(AppColors.secondary)
                    .cornerRadius(12)
                    .padding(.horizontal)
                    
                    // Categories
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Doctor Specialty")
                                .font(.headline)
                            Spacer()
                            Button("See All") { }
                                .font(.subheadline)
                                .foregroundColor(AppColors.primary)
                        }
                        .padding(.horizontal)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 15) {
                                ForEach(MockData.categories) { category in
                                    VStack {
                                        Image(systemName: category.icon)
                                            .font(.largeTitle)
                                            .frame(width: 60, height: 60)
                                            .background(Color.white)
                                            .cornerRadius(30)
                                            .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 5)
                                            .foregroundColor(AppColors.primary)
                                        
                                        Text(category.name)
                                            .font(.caption)
                                            .foregroundColor(AppColors.textSecondary)
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    
                    // Top Doctors
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Top Doctor")
                                .font(.headline)
                            Spacer()
                            Button("See All") { }
                                .font(.subheadline)
                                .foregroundColor(AppColors.primary)
                        }
                        .padding(.horizontal)
                        
                        ForEach(MockData.doctors) { doctor in
                            NavigationLink(destination: DoctorDetailView(doctor: doctor)) {
                                DoctorCard(doctor: doctor)
                            }
                        }
                    }
                }
                .padding(.top)
            }
            .navigationBarHidden(true)
        }
    }
}

struct DoctorCard: View {
    let doctor: Doctor
    
    var body: some View {
        HStack(spacing: 15) {
            AsyncImage(url: URL(string: doctor.imageUrl)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 80, height: 80)
            .clipped()
            .background(AppColors.secondary)
            .cornerRadius(12)
            
            VStack(alignment: .leading, spacing: 5) {
                Text(doctor.name)
                    .font(.headline)
                    .foregroundColor(AppColors.textPrimary)
                
                Text(doctor.specialty)
                    .font(.subheadline)
                    .foregroundColor(AppColors.textSecondary)
                
                HStack {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                        .font(.caption)
                    Text("\(String(format: "%.1f", doctor.rating)) (\(doctor.reviews) Reviews)")
                        .font(.caption)
                        .foregroundColor(AppColors.textSecondary)
                }
            }
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 5)
        .padding(.horizontal)
    }
}

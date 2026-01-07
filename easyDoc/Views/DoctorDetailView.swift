import SwiftUI

struct DoctorDetailView: View {
    let doctor: Doctor
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // Doctor Image Header
                ZStack(alignment: .topLeading) {
                    Color.blue.opacity(0.1)
                        .frame(height: 250)
                    
                    VStack {
                        Spacer()
                        HStack {
                            Spacer()
                            AsyncImage(url: URL(string: doctor.imageUrl)) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            } placeholder: {
                                Color.gray.opacity(0.3)
                            }
                            .frame(height: 200)
                            .clipped()
                            Spacer()
                        }
                    }
                }
                .edgesIgnoringSafeArea(.top)
                
                VStack(alignment: .leading, spacing: 20) {
                    // Header Info
                    HStack {
                        VStack(alignment: .leading) {
                            Text(doctor.name)
                                .font(.title2)
                                .fontWeight(.bold)
                            Text(doctor.specialty)
                                .font(.headline)
                                .foregroundColor(AppColors.textSecondary)
                        }
                        Spacer()
                        HStack {
                            Image(systemName: "star.fill")
                                .foregroundColor(.yellow)
                            Text(String(format: "%.1f", doctor.rating))
                                .fontWeight(.bold)
                        }
                        .padding(8)
                        .background(AppColors.secondary)
                        .cornerRadius(8)
                    }
                    
                    // Stats
                    HStack(spacing: 30) {
                        StatView(value: "\(doctor.patients)+", label: "Patients")
                        StatView(value: "\(doctor.experience)+", label: "Years Exp.")
                        StatView(value: "\(doctor.reviews)+", label: "Reviews")
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(AppColors.secondary.opacity(0.5))
                    .cornerRadius(12)
                    
                    // About
                    VStack(alignment: .leading, spacing: 10) {
                        Text("About Doctor")
                            .font(.headline)
                            .fontWeight(.bold)
                        Text(doctor.about)
                            .font(.body)
                            .foregroundColor(AppColors.textSecondary)
                            .lineLimit(4)
                    }
                    
                    // Working Hours (Static for now)
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Working Hours")
                            .font(.headline)
                            .fontWeight(.bold)
                        Text("Mon - Fri, 09:00 AM - 08:00 PM")
                            .font(.body)
                            .foregroundColor(AppColors.textSecondary)
                    }
                    
                    Spacer(minLength: 20)
                    
                    // Book Button
                    NavigationLink(destination: BookingView(doctor: doctor)) {
                        Text("Book Appointment")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(AppColors.primary)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(30)
                .offset(y: -30)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct StatView: View {
    let value: String
    let label: String
    
    var body: some View {
        VStack {
            Text(value)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundColor(AppColors.primary)
            Text(label)
                .font(.caption)
                .foregroundColor(AppColors.textSecondary)
        }
    }
}

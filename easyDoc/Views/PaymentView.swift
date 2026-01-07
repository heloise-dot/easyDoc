import SwiftUI

struct PaymentView: View {
    let doctor: Doctor
    let date: Date
    let time: String
    @State private var showingSuccess = false
    
    var body: some View {
        VStack(spacing: 20) {
            
            // Appointment Summary Card
            VStack(alignment: .leading, spacing: 10) {
                Text("Appointment Details")
                    .font(.headline)
                
                HStack {
                    AsyncImage(url: URL(string: doctor.imageUrl)) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    } placeholder: {
                        Color.gray.opacity(0.3)
                    }
                    .frame(width: 50, height: 50)
                    .clipped()
                    .background(AppColors.secondary)
                    .cornerRadius(25)
                    
                    VStack(alignment: .leading) {
                        Text(doctor.name)
                            .font(.headline)
                        Text(doctor.specialty)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                }
                
                Divider()
                
                HStack {
                    Text("Date")
                        .foregroundColor(.gray)
                    Spacer()
                    Text(date.formatted(date: .abbreviated, time: .omitted))
                }
                HStack {
                    Text("Time")
                        .foregroundColor(.gray)
                    Spacer()
                    Text(time)
                }
                HStack {
                    Text("Total")
                        .font(.headline)
                    Spacer()
                    Text("$\(String(format: "%.2f", doctor.price))")
                        .font(.headline)
                        .foregroundColor(AppColors.primary)
                }
            }
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .shadow(color: Color.black.opacity(0.05), radius: 5)
            .padding()
            
            // Payment Methods (Mock)
            Text("Payment Method")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
            
            HStack {
                Image(systemName: "creditcard.fill")
                Text("VISA **** 1234")
                Spacer()
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(AppColors.primary)
            }
            .padding()
            .background(AppColors.secondary.opacity(0.3))
            .cornerRadius(12)
            .padding(.horizontal)
            
            Spacer()
            
            Button("Pay Now") {
                showingSuccess = true
            }
            .buttonStyle(PrimaryButtonStyle())
            .padding()
            .sheet(isPresented: $showingSuccess) {
                PaymentSuccessView()
            }
        }
        .navigationTitle("Payment")
    }
}

struct PaymentSuccessView: View {
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            
            Image(systemName: "checkmark.circle.fill")
                .resizable()
                .frame(width: 100, height: 100)
                .foregroundColor(AppColors.success)
            
            Text("Payment Successful!")
                .font(.title)
                .fontWeight(.bold)
            
            Text("Your appointment has been booked successfully.")
                .multilineTextAlignment(.center)
                .foregroundColor(.gray)
                .padding(.horizontal)
            
            Spacer()
            
            Button("Done") {
                // In a real app, this would reset to home.
                // For now, dismiss the sheet.
                presentationMode.wrappedValue.dismiss()
            }
            .buttonStyle(PrimaryButtonStyle())
            .padding()
        }
    }
}

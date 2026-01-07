import SwiftUI

struct BookingView: View {
    let doctor: Doctor
    @State private var selectedDate = Date()
    @State private var selectedTime: String?
    
    let timeSlots = ["09:00 AM", "10:00 AM", "11:00 AM", "01:00 PM", "02:00 PM", "03:00 PM", "04:00 PM"]
    
    var body: some View {
        VStack {
            // Calendar
            DatePicker("Select Date", selection: $selectedDate, displayedComponents: .date)
                .datePickerStyle(GraphicalDatePickerStyle())
                .padding()
                .accentColor(AppColors.primary)
            
            // Time Slots
            Text("Available Time")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(timeSlots, id: \.self) { time in
                        Button(action: {
                            selectedTime = time
                        }) {
                            Text(time)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 10)
                                .background(selectedTime == time ? AppColors.primary : AppColors.secondary)
                                .foregroundColor(selectedTime == time ? .white : AppColors.textPrimary)
                                .cornerRadius(8)
                        }
                    }
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
            
            Spacer()
            
            NavigationLink(destination: PaymentView(doctor: doctor, date: selectedDate, time: selectedTime ?? "")) {
                Text("Confirm Booking")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(selectedTime == nil ? Color.gray : AppColors.primary)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .disabled(selectedTime == nil)
            .padding()
        }
        .navigationTitle("Book Appointment")
    }
}

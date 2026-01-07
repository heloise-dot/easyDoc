import SwiftUI

struct ScheduleView: View {
    @State private var selectedStatus: AppointmentStatus = .upcoming
    
    var body: some View {
        NavigationView {
            VStack {
                // Segmented Control
                Picker("Status", selection: $selectedStatus) {
                    ForEach(AppointmentStatus.allCases, id: \.self) { status in
                        Text(status.rawValue).tag(status)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()
                
                List {
                    ForEach(MockData.appointments.filter { $0.status == selectedStatus }) { appointment in
                        AppointmentRow(appointment: appointment)
                    }
                }
                .listStyle(PlainListStyle())
            }
            .navigationTitle("My Appointments")
        }
    }
}

struct AppointmentRow: View {
    let appointment: Appointment
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: appointment.doctor.imageName)
                .resizable()
                .frame(width: 60, height: 60)
                .background(AppColors.secondary)
                .cornerRadius(10)
                .foregroundColor(AppColors.primary)
            
            VStack(alignment: .leading, spacing: 5) {
                Text(appointment.doctor.name)
                    .font(.headline)
                
                Text(appointment.doctor.specialty)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                HStack {
                    Image(systemName: "calendar")
                        .font(.caption)
                    Text(appointment.date.formatted(date: .abbreviated, time: .omitted))
                        .font(.caption)
                    
                    Image(systemName: "clock")
                        .font(.caption)
                    Text(appointment.time)
                        .font(.caption)
                }
                .foregroundColor(AppColors.textSecondary)
            }
            
            Spacer()
            
            // Action Button (Cancel or Reschedule)
            if appointment.status == .upcoming {
                Button("Cancel") { }
                    .font(.caption)
                    .padding(8)
                    .background(AppColors.secondary)
                    .foregroundColor(AppColors.danger)
                    .cornerRadius(8)
            }
        }
        .padding(.vertical, 8)
    }
}

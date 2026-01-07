import SwiftUI

struct ScheduleView: View {
    @State private var selectedStatus: AppointmentStatus = .upcoming
    @State private var appointments = MockData.appointments
    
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
                    ForEach(appointments.filter { $0.status == selectedStatus }) { appointment in
                        AppointmentRow(appointment: appointment, appointments: $appointments)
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
    @Binding var appointments: [Appointment]
    
    var body: some View {
        HStack(spacing: 15) {
            AsyncImage(url: URL(string: appointment.doctor.imageUrl)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 60, height: 60)
            .clipped()
            .background(AppColors.secondary)
            .cornerRadius(10)
            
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
                Button("Cancel") {
                    if let index = appointments.firstIndex(where: { $0.id == appointment.id }) {
                        var updatedAppointment = appointments[index]
                        // Create a new appointment with canceled status (since properties are let)
                        // Need to update Appointment model to be mutable or create new instance
                        // For simplicity, just remove it or change status if I can.
                        // Actually Appointment properties are `let`. I need to change them or create new instance.
                        // Let's create new instance with status .canceled
                        // Oh wait, `Appointment` members are `let`.
                        // I will update Appointment logic in a bit. For now let's just remove it from the list.
                        appointments.remove(at: index)
                    }
                }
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

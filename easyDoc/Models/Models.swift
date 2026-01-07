import Foundation

enum AppointmentStatus: String, Codable, CaseIterable {
    case upcoming = "Upcoming"
    case completed = "Completed"
    case canceled = "Canceled"
}

struct Doctor: Identifiable, Codable {
    let id: UUID
    let name: String
    let specialty: String
    let location: String
    let rating: Double
    let reviews: Int
    let price: Double
    let about: String
    let patients: Int
    let experience: Int
    let imageUrl: String // Unsplash URL
}

struct Appointment: Identifiable, Codable {
    let id: UUID
    let doctor: Doctor
    let date: Date
    let time: String
    let status: AppointmentStatus
    let type: String // "Messaging" or "Video Call"
}

struct ChatMessage: Identifiable, Codable {
    let id: UUID
    let senderId: UUID
    let text: String
    let timestamp: Date
    let isMe: Bool
}

struct Category: Identifiable {
    let id = UUID()
    let name: String
    let icon: String // System Image Name
}

// Mock Data
class MockData {
    static let doctors = [
        Doctor(id: UUID(), name: "Dr. Jack Pearson", specialty: "Dentist", location: "New York, USA", rating: 4.8, reviews: 120, price: 200, about: "Dr. Jack Pearson is a highly skilled dentist...", patients: 1500, experience: 10, imageUrl: "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80"),
        Doctor(id: UUID(), name: "Dr. Emily Carter", specialty: "Cardiologist", location: "London, UK", rating: 4.9, reviews: 320, price: 350, about: "Specialist in heart health...", patients: 2000, experience: 15, imageUrl: "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80"),
        Doctor(id: UUID(), name: "Dr. Sarah Thompson", specialty: "Neurologist", location: "Chicago, USA", rating: 4.7, reviews: 90, price: 280, about: "Expert in brain disorders...", patients: 800, experience: 8, imageUrl: "https://images.unsplash.com/photo-1594824476967-48c8b964273f?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80"),
    ]
    
    static let categories = [
        Category(name: "General", icon: "stethoscope"),
        Category(name: "Dentist", icon: "mouth"),
        Category(name: "Cardiologist", icon: "heart.text.square"),
        Category(name: "Neurologist", icon: "brain"),
        Category(name: "Orthopedic", icon: "figure.walk"),
    ]
    
    static let appointments = [
        Appointment(id: UUID(), doctor: doctors[0], date: Date(), time: "10:00 AM", status: .upcoming, type: "Video Call"),
        Appointment(id: UUID(), doctor: doctors[1], date: Date().addingTimeInterval(-86400), time: "02:00 PM", status: .completed, type: "Messaging"),
        Appointment(id: UUID(), doctor: doctors[2], date: Date().addingTimeInterval(-172800), time: "09:00 AM", status: .canceled, type: "Voice Call"),
    ]
    
    static let messages = [
        ChatMessage(id: UUID(), senderId: UUID(), text: "Hello doctor, I have a question.", timestamp: Date(), isMe: true),
        ChatMessage(id: UUID(), senderId: UUID(), text: "Hi! How can I help you?", timestamp: Date().addingTimeInterval(60), isMe: false),
    ]
}

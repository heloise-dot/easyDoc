import SwiftUI

struct ChatListView: View {
    var body: some View {
        NavigationView {
            List(MockData.doctors) { doctor in
                NavigationLink(destination: ChatDetailView(doctor: doctor)) {
                    HStack(spacing: 15) {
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
                            Text("Hey, how are you doing?")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                                .lineLimit(1)
                        }
                        
                        Spacer()
                        
                        Text("10:30 AM")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .padding(.vertical, 8)
                }
            }
            .listStyle(PlainListStyle())
            .navigationTitle("Chats")
        }
    }
}

struct ChatDetailView: View {
    let doctor: Doctor
    @State private var messageText = ""
    @State private var messages = MockData.messages
    
    var body: some View {
        VStack {
            ScrollView {
                VStack(spacing: 15) {
                    ForEach(messages) { message in
                        HStack {
                            if message.isMe {
                                Spacer()
                                Text(message.text)
                                    .padding()
                                    .background(AppColors.primary)
                                    .foregroundColor(.white)
                                    .cornerRadius(12)
                                    .cornerRadius(0, corners: .bottomRight)
                            } else {
                                Text(message.text)
                                    .padding()
                                    .background(AppColors.secondary)
                                    .foregroundColor(AppColors.textPrimary)
                                    .cornerRadius(12)
                                    .cornerRadius(0, corners: .bottomLeft)
                                Spacer()
                            }
                        }
                    }
                }
                .padding()
            }
            
            HStack {
                TextField("Type a message...", text: $messageText)
                    .padding()
                    .background(AppColors.secondary)
                    .cornerRadius(20)
                
                Button(action: {
                    if !messageText.isEmpty {
                        let newMessage = ChatMessage(id: UUID(), senderId: UUID(), text: messageText, timestamp: Date(), isMe: true)
                        messages.append(newMessage)
                        messageText = ""
                    }
                }) {
                    Image(systemName: "paperplane.fill")
                        .font(.title2)
                        .foregroundColor(AppColors.primary)
                }
            }
            .padding()
        }
        .navigationTitle(doctor.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// Helper for corner radius
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

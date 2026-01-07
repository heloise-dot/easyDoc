import SwiftUI

struct LoginView: View {
    @Binding var isAuthenticated: Bool
    @State private var email = ""
    @State private var password = ""
    @State private var showSignUp = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {
                Spacer()
                
                Text("Login")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(AppColors.primary)
                
                VStack(spacing: 15) {
                    TextField("Email", text: $email)
                        .padding()
                        .background(AppColors.secondary)
                        .cornerRadius(10)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)
                    
                    SecureField("Password", text: $password)
                        .padding()
                        .background(AppColors.secondary)
                        .cornerRadius(10)
                }
                
                HStack {
                    Spacer()
                    Button("Forgot password?") {
                        // Action
                    }
                    .font(.footnote)
                    .foregroundColor(AppColors.primary)
                }
                
                Button("Login") {
                    isAuthenticated = true
                }
                .buttonStyle(PrimaryButtonStyle())
                
                HStack {
                    Text("Don't have an account?")
                        .foregroundColor(AppColors.textSecondary)
                    Button("Sign Up") {
                        showSignUp = true
                    }
                    .foregroundColor(AppColors.primary)
                    .fontWeight(.bold)
                }
                
                Spacer()
            }
            .padding()
            .navigationDestination(isPresented: $showSignUp) {
                SignUpView(isAuthenticated: $isAuthenticated)
            }
        }
    }
}

struct SignUpView: View {
    @Binding var isAuthenticated: Bool
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    
    var body: some View {
        VStack(spacing: 25) {
            Spacer()
            
            Text("Sign Up")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(AppColors.primary)
            
            VStack(spacing: 15) {
                TextField("Full Name", text: $name)
                    .padding()
                    .background(AppColors.secondary)
                    .cornerRadius(10)
                
                TextField("Email", text: $email)
                    .padding()
                    .background(AppColors.secondary)
                    .cornerRadius(10)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                
                SecureField("Password", text: $password)
                    .padding()
                    .background(AppColors.secondary)
                    .cornerRadius(10)
            }
            
            Button("Sign Up") {
                isAuthenticated = true
            }
            .buttonStyle(PrimaryButtonStyle())
            
            Spacer()
        }
        .padding()
    }
}

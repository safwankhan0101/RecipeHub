import SwiftUI

struct ProfileView: View {

    @StateObject private var viewModel = ProfileViewModel()

    @Binding var showSignInView: Bool

    var body: some View {

        NavigationStack {

            Group {

                if viewModel.isLoading {

                    ProgressView("Loading Profile...")
                        .frame(maxWidth: .infinity,
                               maxHeight: .infinity)

                } else if let user = viewModel.user {

                    ScrollView {

                        VStack(spacing: 24) {

                            ProfileHeaderView(user: user)

                            VStack(alignment: .leading, spacing: 20) {

                                Label(user.email,
                                      systemImage: "envelope.fill")

                                Label(
                                    user.joinedDate.formatted(
                                        date: .abbreviated,
                                        time: .omitted
                                    ),
                                    systemImage: "calendar"
                                )

                            }
                            .frame(maxWidth: .infinity,
                                   alignment: .leading)
                            .padding()
                            .background(Color(.systemGray6))
                            .clipShape(RoundedRectangle(cornerRadius: 16))

                            NavigationLink {

                                EditProfileView(user: user)

                            } label: {

                                Text("Edit Profile")
                                    .font(.headline)
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 55)
                                    .background(.blue)
                                    .clipShape(RoundedRectangle(cornerRadius: 16))

                            }

                            Button(role: .destructive) {

                                do {

                                    try viewModel.logout()

                                    showSignInView = true

                                } catch {

                                    print("Logout Error: \(error.localizedDescription)")

                                }

                            } label: {

                                Label(
                                    "Logout",
                                    systemImage: "rectangle.portrait.and.arrow.right"
                                )
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .frame(height: 55)

                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.red)

                        }
                        .padding()

                    }

                } else {

                    ContentUnavailableView(
                        "Profile Not Found",
                        systemImage: "person.crop.circle.badge.exclamationmark",
                        description: Text("Unable to load your profile. Please try again.")
                    )

                }

            }
            .navigationTitle("Profile")
            .task {

                await viewModel.loadProfile()

            }
            .refreshable {

                await viewModel.loadProfile()

            }

        }

    }

}

#Preview {

    NavigationStack {

        ProfileView(showSignInView: .constant(false))

    }

}

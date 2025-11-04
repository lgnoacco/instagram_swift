//
//  InstagramApp.swift
//  Instagram
//
//  Created by COTEMIG on 23/09/25.
//

import SwiftUI

struct ProfileView: View {
    // Dados de exemplo para o perfil
    let profileImageUrl: String = "https://images.pexels.com/photos/771742/pexels-photo-771742.jpeg" // Sua foto de perfil
    let username: String = "seu_usuario"
    let postsCount: Int = 123
    let followersCount: Int = 4567
    let followingCount: Int = 890

    // << Modelos de dados de exemplo para as publicações no perfil >>
    // Estes links são apenas placeholders. Você pode usar seus links base64 aqui,
    // mas o AsyncImage não os suporta diretamente.
    // Para Base64, você precisaria de uma lógica similar à que usamos nos stories.
    let posts: [ProfilePostItem] = [
        ProfilePostItem(imageUrl: "https://images.pexels.com/photos/1036620/pexels-photo-1036620.jpeg"),
        ProfilePostItem(imageUrl: "https://images.pexels.com/photos/1758144/pexels-photo-1758144.jpeg"),
        ProfilePostItem(imageUrl: "https://images.pexels.com/photos/1105666/pexels-photo-1105666.jpeg"),
        ProfilePostItem(imageUrl: "https://images.pexels.com/photos/163036/mario-bros-figure-mushroom-163036.jpeg"),
        ProfilePostItem(imageUrl: "https://images.pexels.com/photos/208583/pexels-photo-208583.jpeg"),
        ProfilePostItem(imageUrl: "https://images.pexels.com/photos/258293/pexels-photo-258293.jpeg"),
        ProfilePostItem(imageUrl: "https://images.pexels.com/photos/248519/pexels-photo-248519.jpeg"),
        ProfilePostItem(imageUrl: "https://images.pexels.com/photos/247929/pexels-photo-247929.jpeg"),
        ProfilePostItem(imageUrl: "https://images.pexels.com/photos/248159/pexels-photo-248159.jpeg"),
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                // MARK: - Header do Perfil (Foto, Contadores)
                HStack {
                    AsyncImage(url: URL(string: profileImageUrl)) { image in
                        image.resizable().scaledToFill()
                    } placeholder: {
                        Color.gray.opacity(0.3)
                    }
                    .frame(width: 80, height: 80)
                    .clipShape(Circle())
                    .padding(.leading)

                    Spacer()

                    HStack(spacing: 20) {
                        ProfileStatView(count: postsCount, label: "Publicações")
                        ProfileStatView(count: followersCount, label: "Seguidores")
                        ProfileStatView(count: followingCount, label: "Seguindo")
                    }
                    .padding(.trailing)
                }

                // MARK: - Nome de Usuário e Descrição (opcional)
                Text(username)
                    .font(.headline)
                    .padding(.leading)
                
                Text("Bio: Escreva algo sobre você aqui.")
                    .font(.subheadline)
                    .padding(.leading)
                    .padding(.bottom, 5)

                // MARK: - Botão de Editar Perfil
                Button(action: {
                    // Ação para editar perfil
                    print("Editar Perfil clicado")
                }) {
                    Text("Editar Perfil")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(Color.clear)
                        .foregroundColor(.black)
                        .border(Color.gray, width: 1)
                        .cornerRadius(5) // Bordas arredondadas
                }
                .padding(.horizontal)
                .padding(.bottom, 15)

                // MARK: - Grade de Publicações
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 1), count: 3), spacing: 1) {
                    ForEach(posts) { post in
                        AsyncImage(url: URL(string: post.imageUrl)) { image in
                            image.resizable().scaledToFill()
                        } placeholder: {
                            Color.gray.opacity(0.3)
                        }
                        .frame(minWidth: 0, maxWidth: .infinity)
                        .aspectRatio(1, contentMode: .fit) // Força a imagem a ser quadrada
                        .clipped() // Garante que a imagem não saia dos limites do frame
                    }
                }
            }
        }
        .navigationTitle(username)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { // Ícone de menu no canto superior direito
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    print("Menu clicado")
                }) {
                    Image(systemName: "line.horizontal.3")
                        .foregroundColor(.black)
                }
            }
        }
    }
}

// MARK: - Componente Auxiliar para Estatísticas do Perfil
struct ProfileStatView: View {
    let count: Int
    let label: String

    var body: some View {
        VStack {
            Text("\(count)").font(.headline)
            Text(label).font(.subheadline)
        }
    }
}

// MARK: - Modelo de Dados para Publicações do Perfil
struct ProfilePostItem: Identifiable {
    let id = UUID()
    let imageUrl: String
}

// MARK: - Preview para ProfileView
struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            ProfileView()
        }
    }
}

import SwiftUI

struct SavedSongCard: View {
    let song: Song
    
    var body: some View {
        HStack(spacing: 12) {
            
            // As fallback for missing image in assets, use an AsyncImage or just a circle
            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 40)
                .overlay(
                    Image(song.imageName)
                        .resizable()
                        .scaledToFill()
                        .clipShape(Circle())
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(song.title)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.white)
                
                Text(song.artist)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.8))
            }
            
            Spacer()
            
            Image(systemName: "arrow.up.forward.square")
                .foregroundColor(.white.opacity(0.8))
        }
        .padding()
        // Replaced custom Color and glassEffect with a solid dark background for compatibility
        .background(Color.clear) 
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(SampleData.songs) { song in
            SavedSongCard(song: song)
        }
    }
    .background(Color(red: 0.12, green: 0.09, blue: 0.18))
    .padding()
    .background(Color.black)
}

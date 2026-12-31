//
//  CascadeDeletionView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//

import SwiftUI
import SwiftData

@Model
final class CascadePlaylist {
  var name: String
  @Relationship(deleteRule: .cascade, inverse: \CascadeSong.playlist)   // delete the playlist: delete its songs
  var songs: [CascadeSong] = []
  init(name: String) { self.name = name }
}

@Model
final class CascadeArtist {
  var name: String
  @Relationship(deleteRule: .nullify, inverse: \CascadeSong.artist)     // delete the artist: songs stay
  var songs: [CascadeSong] = []
  init(name: String) { self.name = name }
}

@Model
final class CascadeSong {
  var title: String
  var playlist: CascadePlaylist?
  var artist: CascadeArtist?
  init(title: String) { self.title = title }
}

struct CascadeDeletionView: View {
  @Environment(\.modelContext) private var context
  @Query(sort: \CascadeSong.title) private var songs: [CascadeSong]
  @Query private var playlists: [CascadePlaylist]
  @Query private var artists: [CascadeArtist]

  var body: some View {
    VStack(spacing: 12) {
      List(songs) { song in
        HStack {
          Text(song.title)
          Spacer()
          Text(song.artist?.name ?? "Unknown artist").foregroundStyle(.secondary)
        }
      }

      Button("Create playlist, artist and 3 songs") {
        let playlist = CascadePlaylist(name: "Road trip")
        let artist = CascadeArtist(name: "Nova")
        context.insert(playlist)
        context.insert(artist)
        for title in ["Sunrise", "Highway", "Home"] {
          let song = CascadeSong(title: title)
          context.insert(song)
          song.playlist = playlist
          song.artist = artist
        }
      }

      HStack {
        Button("Delete artist") { artists.forEach { context.delete($0) } }          // nullify
        Button("Delete playlist", role: .destructive) { playlists.forEach { context.delete($0) } }   // cascade
      }
    }
    .buttonStyle(.bordered)
    .padding()
  }
}

#Preview {
  CascadeDeletionView()
    .modelContainer(for: [CascadePlaylist.self, CascadeArtist.self, CascadeSong.self], inMemory: true)
}

// Output: tap "Create...": Highway, Home, Sunrise, each with the artist "Nova".
//   "Delete artist": the 3 songs STAY and now say "Unknown artist" (nullify).
//   Create again, then "Delete playlist": all songs disappear (cascade).

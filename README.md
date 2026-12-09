# MovieNight

Pick a movie together. MovieNight lets you browse popular movies from TMDB, search them, read their details, write a short review, and plan a movie night in a room with friends.

Final project for the iOS course. Swift, UIKit and Storyboards only. Minimum iOS 16.6, portrait only.

## Features

- **Movies tab:** a grid of popular movies from TMDB, with a search button.
- **Search:** results list with loading, empty and error states and a Retry alert.
- **Movie detail:** poster, rating and overview. From here you can add the movie to a room or write a review.
- **Add Review (modal):** emoji rating, text, watched date and "would watch again". The result comes back to the detail screen.
- **Rooms tab:** create rooms, see invitations (accept or decline), open a room, choose its movie or delete it. Everything is saved on the device.
- Animated logo intro on launch, dark appearance.

## Setup

1. Get a free API key at <https://www.themoviedb.org/settings/api>.
2. Copy the example file and put your key in it:

   ```bash
   cp Secrets.example.xcconfig Secrets.xcconfig
   ```

   Then edit `Secrets.xcconfig`:

   ```
   TMDB_API_KEY = your_key_here
   ```

   `Secrets.xcconfig` is in `.gitignore`, so the key is never committed.
3. Open `MovieNight.xcodeproj` and run the `MovieNight` scheme on an iPhone simulator. Swift Package Manager fetches Kingfisher on the first build.

Without a key the app still starts, and shows an error alert that says the key is missing.

## How the key is read

`Config.xcconfig` includes `Secrets.xcconfig` (if it exists). The value goes into `Info.plist` as `TMDB_API_KEY`, and `TMDBMovieService` reads it from the bundle. The key is never written in Swift code.

## Architecture

```
MovieNight/
├── App/          AppDelegate, SceneDelegate, MainTabBarController (tabs + logo intro)
├── Models/       Movie, Review, Room, Invitation (Codable where they are stored or decoded)
├── Networks/     MovieServicing (protocol), TMDBMovieService, MockMovieService,
│                 ImageLoading (protocol), KingfisherImageLoader, NetworkError
├── Storage/      RoomStoring (protocol), UserDefaultsRoomStore
├── Screens/      One storyboard and view controller per screen
└── Views/        Cells and reusable views (MovieCell, MovieGridCell, RatingView, ...)
```

- **Networking:** `URLSession.shared.dataTask` with the three checks (error, status code, data), `Codable` with `CodingKeys`, results as `Result<[Movie], Error>`, UI updates on the main queue with `[weak self]`.
- **Protocols for dependencies:** screens depend on `MovieServicing`, `ImageLoading` and `RoomStoring`, not on concrete types. Each has more than one implementation or can be swapped (TMDB or mock service).
- **Data forward:** a view controller receives its data in a required `init(coder:movie:)` and keeps it in a `private let`.
- **Data back:** `RatingViewDelegate` (custom delegate), `RoomCreationDelegate` (custom delegate) and a closure (`onSave` in Add Review).
- **Screen states:** Search uses a `State` enum and one `render(_:)` function with a `switch`.
- **Kingfisher** (Swift Package Manager) is used in one file only, behind `ImageLoading`.

## Requirements covered

| Requirement | Where |
|---|---|
| List from an API, custom cell, cell reuse | Search, `MovieCell`, `prepareForReuse` |
| Collection view | Home grid, `MovieGridCell` |
| Detail screen, data passed forward | `MovieDetailViewController` |
| Modal presentation, data passed back | Add Review, Create Room |
| Custom delegate protocols | `RatingViewDelegate`, `RoomCreationDelegate` |
| Tab bar and navigation | `MainTabBarController`, navigation stacks |
| Loading, empty and error states | Search, Home |
| SPM dependency | Kingfisher, `Package.resolved` committed |
| UI components | label, button, image view, text view, date picker, switch, search bar, activity indicator, table and collection view |

## Screenshots

Screenshots are in the `screenshots/` folder.

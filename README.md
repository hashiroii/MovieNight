# MovieNight

Pick a movie together. MovieNight lets you browse popular movies from TMDB, search them, read their details, write a short review, and plan a movie night in a room with friends.

Final project for the iOS course. Swift, UIKit and Storyboards only. Minimum iOS 16.6, portrait only.

## Team

| Name | GitHub |
|---|---|
| Magzhan | [hashiroii](https://github.com/hashiroii) |
| Diana | [dibsnvas](https://github.com/dibsnvas) |

## API

[The Movie Database (TMDB) API v3](https://developer.themoviedb.org/docs): popular movies (`/movie/popular`), search (`/search/movie`) and posters from the TMDB image CDN.

## Features

- **Movies tab:** a grid of popular movies from TMDB, with a search button.
- **Search:** results list with loading, empty and error states and a Retry alert.
- **Movie detail:** poster, rating and overview. From here you can add the movie to a room or write a review.
- **Add Review (modal):** emoji rating, text, watched date and "would watch again". The result comes back to the detail screen.
- **Rooms tab:** create rooms, see invitations (accept or decline), open a room, choose its movie or delete it. Everything is saved on the device.
- **Profile tab:** your name and bio, review stats (count, average rating, rewatch count), a gallery of your reviews, and Edit Profile (modal). Open a review to share or delete it.
- Reviews and profile are saved on the device, so they survive a restart.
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
├── Models/       Movie, Review, Profile, Room, Invitation (Codable where they are stored or decoded)
├── Networks/     MovieServicing (protocol), TMDBMovieService, MockMovieService,
│                 ImageLoading (protocol), KingfisherImageLoader, NetworkError
├── Storage/      RoomStoring, ReviewStoring, ProfileStoring (protocols) and their UserDefaults stores
├── Screens/      One storyboard and view controller per screen
└── Views/        Cells and reusable views (MovieCell, MovieGridCell, RatingView, ...)
```

- **Networking:** `URLSession.shared.dataTask` with the three checks (error, status code, data), `Codable` with `CodingKeys`, results as `Result<[Movie], Error>`, UI updates on the main queue with `[weak self]`.
- **Protocols for dependencies:** screens depend on `MovieServicing`, `ImageLoading`, `RoomStoring`, `ReviewStoring` and `ProfileStoring`, not on concrete types. Each has more than one implementation or can be swapped (TMDB or mock service).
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
| Custom delegate protocols | `RatingViewDelegate`, `RoomCreationDelegate`, `EditProfileDelegate` |
| Tab bar and navigation | `MainTabBarController`, navigation stacks |
| Loading, empty and error states | Search, Home |
| SPM dependency | Kingfisher, `Package.resolved` committed |
| UI components | label, button, image view, text view, date picker, switch, search bar, activity indicator, table and collection view |

## Swift packages

| Package | Why |
|---|---|
| [Kingfisher](https://github.com/onevcat/Kingfisher) 8.17.1 | Downloads and caches posters, and cancels the download when a cell is reused, so a cell never shows the wrong image after scrolling. Used in one file behind the `ImageLoading` protocol. |

## Who owns what

Each of us can explain every part of the app. This is who wrote it first.

| Magzhan | Diana |
|---|---|
| Networking: `MovieServicing`, TMDB and mock services, `Codable` models, API key setup | Rooms tab: list, empty state, delete |
| Home grid and Search (debounce, states) | Create Room (modal) and `RoomCreationDelegate` |
| Movie Detail and Add Review (modal, `RatingView`, `RatingViewDelegate`, closure) | Invitations (accept or decline) and the badge |
| Saved reviews: `ReviewStoring`, UserDefaults store | Room details and `RoomStoring` |
| Profile, Review Detail and Edit Profile (`EditProfileDelegate`) | Tab bar controller and the launch animation |
| App icon, launch screen, README | Reusable views: `PaddedTextField`, `GradientView`, cells |

## Screenshots

### Movies

| Home | Search | Search results |
|---|---|---|
| <img src="screenshots/01-home.png" width="220"> | <img src="screenshots/02-search-popular.png" width="220"> | <img src="screenshots/03-search-results.png" width="220"> |

| Movie detail | Add Review (modal) | Detail after a review |
|---|---|---|
| <img src="screenshots/04-detail.png" width="220"> | <img src="screenshots/05-add-review.png" width="220"> | <img src="screenshots/06-detail-reviewed.png" width="220"> |

### Rooms

| Rooms (empty) | Rooms | Create Room (modal) |
|---|---|---|
| <img src="screenshots/07-rooms-empty.png" width="220"> | <img src="screenshots/08-rooms.png" width="220"> | <img src="screenshots/09-create-room.png" width="220"> |

| Room details | Invitations |
|---|---|
| <img src="screenshots/10-room-detail.png" width="220"> | <img src="screenshots/11-invitations.png" width="220"> |

### Profile

| Profile | Edit Profile (modal) | Review details |
|---|---|---|
| <img src="screenshots/12-profile.png" width="220"> | <img src="screenshots/13-edit-profile.png" width="220"> | <img src="screenshots/14-review-detail.png" width="220"> |

### Loading, empty and error states

| Home loading | Search loading | Search empty |
|---|---|---|
| <img src="screenshots/18-home-loading.png" width="220"> | <img src="screenshots/19-search-loading.png" width="220"> | <img src="screenshots/16-search-empty.png" width="220"> |

| Home error | Search error |
|---|---|
| <img src="screenshots/15-home-error.png" width="220"> | <img src="screenshots/17-search-error.png" width="220"> |

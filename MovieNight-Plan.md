# Movie Night: Final Project Plan (5 days, 2 people)

Swift + UIKit, Storyboard only. API: TMDB. Both of us must be able to explain every part at the defense.

## App shape
- Tab bar: **Movies** | **Rooms**
- Movies: list from TMDB (custom cell, poster, title, rating), search. Tap pushes **Movie detail**.
- Movie detail: poster, overview, rating, genres, button "Add to room". The button opens the **Create Room** modal (Cancel / Done) and the result comes back through our own delegate.
- Rooms: local rooms and invitations (Accept / Decline), saved on the device.
- Not building: voting backend, AI analysis. Figma styling (dark, red accent) yes, extra features no.

## API
- Docs: https://developer.themoviedb.org/docs
- Base: `https://api.themoviedb.org/3`
- Endpoints: `/movie/popular`, `/search/movie?query=`, `/movie/{id}`, `/genre/movie/list`
- Images: `https://image.tmdb.org/t/p/w500/{poster_path}`
- Key: each of us gets a free key. It goes in `Secrets.xcconfig` (gitignored) and is read from Info.plist. Commit a `Secrets.example.xcconfig` without the key. Never put the key in code.

## Split
**A: data and list**
- Models (Codable + CodingKeys), `MovieService` behind `MovieServicing`, one mock
- Movies list: custom cell, loading / empty / error states with Retry, correct cell reuse
- Kingfisher via SPM, wrapped behind an `ImageLoading` protocol (only one file imports it), `Package.resolved` committed
- App icon, launch screen, `.gitignore`

**B: navigation, UI and delegates**
- Tab bar and navigation structure
- Movie detail screen (data passed in via `init`, `private let`)
- Create Room modal in its own navigation controller, custom delegate `RoomCreationDelegate`, data passed back
- Rooms and Invitations screens, local storage
- Auto Layout check on iPhone SE and Pro Max, README screenshots

## Days
**Day 1.** Approve TMDB with the lecturer. A creates the repo, `.gitignore`, empty project with tab bar and navigation, pushes. B clones, gets a TMDB key, makes the Secrets setup work. A: `Movie` model and the first API call. B: Figma styling (colors, fonts) as shared constants.

**Day 2.** A: service, mock, list screen with all states. B: detail screen layout in the Storyboard (stack views, no constraints in code), receives a `Movie` through `init`.

**Day 3.** A: search, cell reuse fix, Kingfisher wrapped. B: Create Room modal, delegate, data back to the previous screen. Both: zero warnings on every merge.

**Day 4.** B: Rooms and Invitations with local storage. A: error cases (Wi-Fi off, bad response), nil-safety (no `!`), view controllers under ~300 lines, `// MARK:` sections. Both: check iPhone SE and Pro Max.

**Day 5.** README: app name, one-line description, team, API with docs link, screenshots of every screen (including loading and error), packages and why, topics each owns. Fresh clone and build test. Walkthrough: each of us explains the other's half out loud and makes one small change on the spot.

## Git rules
- Own branch each, small commits, merge to main. Both names must show in `git shortlog -sn`.
- Only one of us edits a given Storyboard scene. Separate scenes avoid merge conflicts.
- Commit every day. No single commit the night before.

## Checklist before submitting
- [ ] 3+ screens, data forward and back, one modal, tab bar
- [ ] List from the API, detail on tap
- [ ] Loading and error states visible
- [ ] Networking separate from view controllers
- [ ] One custom delegate protocol
- [ ] SPM package, `Package.resolved` committed
- [ ] App icon and launch screen
- [ ] 5+ standard UI components, outlets `private`
- [ ] Zero compiler and Auto Layout warnings
- [ ] No API key in the repo
- [ ] README complete

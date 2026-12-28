
#        # DocApp — iOS client for a doctor appointment app (HealthTech)

A native iOS app where patients can browse doctors, compare them by price, experience and rating, and check available services and prices before booking.

## Screenshots

<img src="Screenshots/1.png" width="250"> <img src="Screenshots/2.png" width="250"> <img src="Screenshots/3.png" width="250">

## Features

- **Doctor list:** cards with photo, full name, star rating, specialization, years of experience and starting price.
- **Search:** search doctors by full name (last name, first name, patronymic).
- **Sorting:** sort by price, experience or rating. Tapping the same option again switches between ascending and descending order.
- **Favorites:** add or remove a doctor with an animated heart button. A toolbar button filters the list to favorites only. Favorites are saved between app launches.
- **Doctor profile:** experience, qualification category, education, place of work and minimum price.
- **Booking button state:** the "Book" button is active only when the doctor has free time slots; otherwise it shows "No available schedule".
- **Service prices:** a separate screen with available services (video consultation, chat, home visit, clinic visit) and their prices. Services without a price are hidden.
- **Tab bar:** Home, Appointments, Chat (with an unread badge) and Profile. Appointments, Chat and Profile are placeholders for future features.

## Tech stack

Swift, SwiftUI, MVVM, Combine, NavigationStack, Codable, UserDefaults, AsyncImage

## Architecture

The app follows the MVVM pattern.

- **Model:** Decodable structs (`User`, `Specialization`, `Rating`, `Education` and others) that mirror the nested API response (`Response` → `Record` → `UsersData` → `users`).
- **DataManager:** loads `doctors.json` from the app bundle and decodes it with `JSONDecoder` using `.convertFromSnakeCase`.
- **ViewModel:** `ContentViewModel` (`ObservableObject`) holds the screen state with `@Published` properties and contains the logic for search, sorting, favorites filtering and saving favorites to `UserDefaults`.
- **Views:** SwiftUI screens (`ContentView`, `DoctorDetailView`, `ServicePricesView`) and reusable components (`DoctorRowView`, `SearchBar`, `SortBar`, `StarRatingView`).
- **Navigation:** `NavigationStack` with `NavigationPath` and a type-safe `Route` enum for programmatic navigation between screens.
- **Extensions:** computed properties for display logic, such as the minimum price, formatted experience and slot availability.

## My contribution

Solo project: the data models and JSON decoding, `ContentViewModel` (search, sorting, favorites), navigation, all screens and reusable components are implemented by me. The UI follows a provided design mockup.

## How to run

Requirements: Xcode 15 or later, iOS 17.6+. No third-party dependencies.

1. Clone the repository and open the `.xcodeproj` file in Xcode.
2. Select an iPhone simulator and press **Run** (⌘R).

Doctor data is loaded from the bundled `doctors.json` file, so no network connection, mock server or API keys are needed.

## Links

- TestFlight / App Store: not published yet.

## Limitations / What I'd improve

**Data & networking**
- Doctors are loaded synchronously from a bundled `doctors.json`; there is no real API layer, so no loading, empty or error states. Next step: `URLSession` with `async/await`, a `Loading / Loaded / Failed` view state, and pull-to-refresh.
- The response contains `count: 91` but only 21 doctors, so pagination (infinite scroll) is not handled.
- Some JSON fields are intentionally not modelled (for example, dates and the `file` of advanced training), and `work_expirience` has a typo in the API that I mirror in the model.

**Features**
- "Book" leads to the price screen only; there is no real booking flow (slot selection, confirmation, request to a backend), although the data has `free_reception_time`.
- Doctor description is missing: the design has a text block, but the JSON has no such field.
- Favorites are stored locally in `UserDefaults` by doctor ID and are not synced with a server. The `is_favorite` field from the JSON is ignored.
- Search works only by full name; it could also cover specializations. There are no filters (specialization, price range).
- Tabs other than the main one are placeholders.

**Business-logic assumptions**
- A price of `0` is treated as "service not provided", and "from X ₽" is the lowest non-zero price. This should be confirmed with the backend.
- "Has free slots" is derived from `free_reception_time` or `nearest_reception_time`; the two fields are not always consistent in the sample data.

**Technical debt**
- `AsyncImage` has no disk cache; I'd switch to Kingfisher or Nuke for smoother scrolling.
- Strings are hardcoded in Russian (no `Localizable.strings`), and Russian plural forms ("год / года / лет") are done manually.
- No unit tests yet. First candidates: JSON decoding, `minPrice`, sorting and filtering in `ContentViewModel`.
- Accessibility (Dynamic Type, VoiceOver labels) has not been checked.

## What I learned / Challenges and solutions

- **Decoding a nested API response.** The JSON has several levels of nesting and snake_case keys. I modeled each level as a separate `Decodable` struct and used `.convertFromSnakeCase` instead of writing manual `CodingKeys`.
- **Programmatic navigation.** To move between the list, the doctor profile and the price screen, I used `NavigationStack` with `NavigationPath` and a `Route` enum. Because `User` contains nested types that aren't `Hashable`, I made `User` conform to `Hashable` by its `id` only.
- **Sorting with toggled direction.** Tapping the active sort option reverses the order, and doctors without a price are always placed at the end of the list instead of breaking the sort.
- **Saving favorites.** `UserDefaults` can't store a `Set<UUID>` directly, so favorite IDs are converted to strings when saving and back to `UUID` when loading.
- **Partial star rating.** To show ratings like 4.5, each star is filled with a mask whose width is calculated with `GeometryReader`.
- **Russian plural forms.** Experience is shown with the correct word form ("1 год", "3 года", "5 лет"), including the special case for 11–14.
- **Keeping views clean.** Display logic (minimum price, price text, slot availability) lives in `User` extensions, so views only show ready-to-use values.

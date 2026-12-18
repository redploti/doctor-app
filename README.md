
       DOCTOR APP — iOS client for a doctor appointment booking app (HealthTech)

A doctor appointment booking app.

Screenshots

<img src="screenshots/1" width="250"> <img src="screenshots/2" width="250"> <img src="screenshots/3" width="250">

Features
 
	•	Doctor list: cards with photo, full name, star rating, specialization, years of experience and starting price.
	•	Search: search doctors by full name (last name, first name, patronymic).
	•	Sorting: sort by price, experience or rating. Tapping the same option again switches between ascending and descending order.
	•	Favorites: add or remove a doctor with an animated heart button. A toolbar button filters the list to favorites only. Favorites are saved between app launches.
	•	Doctor profile: experience, qualification category, education, place of work and minimum price.
	•	Booking button state: the "Book" button is active only when the doctor has free time slots; otherwise it shows "No available schedule".
	•	Service prices: a separate screen with available services (video consultation, chat, home visit, clinic visit) and their prices. Services without a price are hidden.
	•	Tab bar: Home, Appointments, Chat (with an unread badge) and Profile. Appointments, Chat and Profile are placeholders for future features.
 
Tech stack
 
   •      SwiftUI
   •      MVVM
   •      Combine
   •      NavigationStack
   •      Codable
   •      UserDefaults
   •      AsyncImage
 
Architecture
 
The app follows the MVVM pattern.
	•	Model: Decodable structs (User, Specialization, Rating, Education and others) that mirror the nested API response (Response → Record → UsersData → users).
	•	DataManager: loads doctors.json from the app bundle and decodes it with JSONDecoder using .convertFromSnakeCase.
	•	ViewModel: ContentViewModel (ObservableObject) holds the screen state with @Published properties and contains the logic for search, sorting, favorites filtering and saving favorites to UserDefaults.
	•	Views: SwiftUI screens (ContentView, DoctorDetailView, ServicePricesView) and reusable components (DoctorRowView, SearchBar, SortBar, StarRatingView).
	•	Navigation: NavigationStack with NavigationPath and a type-safe Route enum for programmatic navigation between screens.
	•	Extensions: computed properties for display logic, such as the minimum price, formatted experience and slot availability.
 
How to run
 
Requirements: Xcode 15 or later, iOS 17+. No third-party dependencies.

Doctor data is loaded from the bundled doctors.json file, so no network connection or API keys are needed.
 
What I learned / Challenges and solutions

	•	Decoding a nested API response. The JSON has several levels of nesting and snake_case keys. I modeled each level as a separate Decodable struct and used .convertFromSnakeCase instead of writing manual CodingKeys.
	•	Programmatic navigation. To move between the list, the doctor profile and the price screen, I used NavigationStack with NavigationPath and a Route enum. Because User contains nested types that aren't Hashable, I made User conform to Hashable by its id only.
	•	Sorting with toggled direction. Tapping the active sort option reverses the order, and doctors without a price are always placed at the end of the list instead of breaking the sort.
	•	Saving favorites. UserDefaults can't store a Set<UUID> directly, so favorite IDs are converted to strings when saving and back to UUID when loading.
	•	Partial star rating. To show ratings like 4.5, each star is filled with a mask whose width is calculated with GeometryReader.
	•	Russian plural forms. Experience is shown with the correct word form ("1 год", "3 года", "5 лет"), including the special case for 11–14.
	•	Keeping views clean. Display logic (minimum price, price text, slot availability) lives in User extensions, so views only show ready-to-use values.




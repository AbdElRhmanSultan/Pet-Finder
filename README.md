# Pet-Finder

A SwiftUI iOS client for the Petfinder API: browse adoptable pets by type, page through the listings, and open any animal's adoption page without leaving the app.

**Petfinder decommissioned this API on 2 December 2025 and its host no longer resolves, so the app cannot be run against live data today. It is kept here as a working example of the architecture rather than a runnable product.**

## What it does

- Lists adoptable pets from the Petfinder API v2, with six filter tabs: All, Cat, Dog, Bird, Horse, Rabbit.
- Infinite scrolling: the next page loads automatically when you reach the bottom, and stops when the API says there is nothing more.
- Each row shows the photo, name, gender, size, colour and location, with a species placeholder image when the pet has no photo.
- Tapping a pet opens a detail screen with the full record and a button that loads the pet's adoption page in an in-app WKWebView.
- Proper loading, failure and empty states, each with its own view, so a failed request or an empty result never leaves a blank screen.

## Stack

- Swift 5, SwiftUI, iOS 16.4 and later.
- Combine for the whole data flow, Alamofire for the HTTP layer.
- OAuth2 client credentials against Petfinder's `/oauth2/token`: the token is fetched on first use, attached to every request, and cleared so it can be re-fetched when a call comes back 401.
- Layered by feature, not by file type: Presentation, Domain (repository protocol and use cases), Data (remote data source, request and response DTOs, mappers to the domain model).
- Dependency injection through a small container with `@Inject` and `@Provide` property wrappers, set up once at app launch.
- Custom `AsyncImage`-style view with its own loading and failure handling, and a reusable `ListView` that wraps the loading, failure and empty cases.

## Layout

    Pet-Finder/
      Core/            app entry, networking, DI container, shared views, resources
      Features/
        Common/        shared token and configuration
        Pets/
          Data/        PetAPI, data source, DTOs, mappers, repository
          Domain/      repository protocol, GetAccessToken and GetPets use cases
          Presentation/ list, cell, details, web view, view model

## Running it

The app builds and launches, but every request fails at DNS: api.petfinder.com stopped resolving when the API was retired on 2 December 2025, and there is no developer portal left to register a key in. That is the API's doing, not the code's.

Pointing it at live data would mean replacing the data source. RescueGroups.org publishes an adoptable-pet API with free public keys, and `PetsDataSource` is the only file that would need rewriting; the presentation and domain layers would not change.

## What I would do next

- Unit tests for the DTO to domain mappers and the pagination logic in `PetsViewModel`. Both are pure logic and testable with no network at all, which matters more than usual now that the upstream service is gone.
- Move the credentials out of `Variables.swift` into a git-ignored configuration, and delete the dead Petfinder values from the repo. They open nothing now; the point is not shipping the pattern in the first place.
- Delete `Core/BasicFiles/ContentView.swift`, which is still the Xcode template file and is not used.
- If it were ever pointed at a live API, the swap above is the whole job. Nothing in the presentation or domain layers would need to change, which is the argument for the layering in the first place.

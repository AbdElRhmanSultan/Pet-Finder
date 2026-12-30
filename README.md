# Pet-Finder

A SwiftUI iOS client for the Petfinder API. Browse adoptable pets by type, page through the listings, and open any animal's adoption page without leaving the app.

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

The app needs a free Petfinder developer key. Register at petfinder.com/developers, which gives you a client ID and a client secret.

Keep those out of source control. Create a local file that is listed in `.gitignore` holding the two values, and read them from there at build time. The app expects `clientIdKey` and `clientSecretKey`; where they come from is a local setup detail, not something that belongs in the repository.

## Screenshots

Replace these with real captures from the simulator.

| List | Filter | Details |
| --- | --- | --- |
| ![list](screenshots/list.png) | ![filter](screenshots/filter.png) | ![details](screenshots/details.png) |

## What I would do next

- Unit tests. The two that would pay off first are the DTO to domain mappers and the pagination logic in `PetsViewModel`, both of which are pure logic and easy to test.
- Move the credentials out of the source file into a git-ignored configuration, and refresh the key that has been public in this repo.
- Delete `Core/BasicFiles/ContentView.swift`, which is still the Xcode template file and is not used.
